// Look at a YouTube video the way a viewer would, without saving the video.
//
//   node study.js search "<words>"            list matching videos
//   node study.js stills <videoId> <outDir>   the three public still pictures YouTube publishes for a video
//   node study.js look <videoId> <outDir>     open the video page; write preview frames, captions and facts
//   node study.js play <videoId> <outDir> [seconds between frames] [start] [end]
//                                             play it in the browser and photograph the player as it runs
//
// "look" uses the preview strips YouTube shows when you hover over the progress bar: small
// pictures every few seconds. "play" needs the video stream itself (*.googlevideo.com).
// Pictures go to <outDir>, which should be a temporary folder: they are for reading, not keeping.
const { chromium } = require('playwright');
const fs = require('fs');
const path = require('path');

const proxy = process.env.HTTPS_PROXY ? { server: process.env.HTTPS_PROXY } : undefined;

async function open(url) {
  const browser = await chromium.launch({ proxy, args: ['--autoplay-policy=no-user-gesture-required'] });
  const page = await browser.newPage({ viewport: { width: 1280, height: 720 }, locale: 'en-US' });
  await page.goto(url, { waitUntil: 'domcontentloaded', timeout: 60000 });
  return { browser, page };
}

async function search(words) {
  const { browser, page } = await open('https://www.youtube.com/results?search_query=' + encodeURIComponent(words));
  await page.waitForTimeout(3000);
  const found = await page.evaluate(() => {
    const out = [];
    const walk = o => {
      if (!o || typeof o !== 'object') return;
      if (o.videoRenderer) {
        const v = o.videoRenderer;
        out.push({ id: v.videoId, title: v.title?.runs?.[0]?.text, length: v.lengthText?.simpleText, channel: v.ownerText?.runs?.[0]?.text });
      }
      for (const k in o) walk(o[k]);
    };
    walk(window.ytInitialData);
    return out;
  });
  await browser.close();
  for (const v of found) console.log(`${v.id}  ${(v.length || '?').padStart(7)}  ${v.title}  [${v.channel}]`);
}

async function stills(id, outDir) {
  fs.mkdirSync(outDir, { recursive: true });
  const { request } = require('playwright');
  const api = await request.newContext({ proxy });
  let n = 0;
  for (const k of [1, 2, 3]) {
    const r = await api.get(`https://i.ytimg.com/vi/${id}/hq${k}.jpg`);
    if (!r.ok()) continue;
    fs.writeFileSync(path.join(outDir, `${id}-${k}.jpg`), await r.body());
    n++;
  }
  await api.dispose();
  console.log(`${n} stills for ${id}`);
}

async function playerResponse(page) {
  return page.evaluate(() => window.ytInitialPlayerResponse || null);
}

async function look(id, outDir) {
  fs.mkdirSync(outDir, { recursive: true });
  const { browser, page } = await open('https://www.youtube.com/watch?v=' + id);
  await page.waitForTimeout(3000);
  const pr = await playerResponse(page);
  if (!pr || !pr.videoDetails) {
    await page.screenshot({ path: path.join(outDir, 'page.png') });
    await browser.close();
    throw new Error('no player data: ' + (pr?.playabilityStatus?.reason || 'page did not provide it (see page.png)'));
  }
  const d = pr.videoDetails;
  const facts = {
    id, title: d.title, channel: d.author, seconds: Number(d.lengthSeconds), views: Number(d.viewCount),
    playable: pr.playabilityStatus?.status, reason: pr.playabilityStatus?.reason || null,
    description: d.shortDescription,
  };

  // Captions, if the video has them.
  const tracks = pr.captions?.playerCaptionsTracklistRenderer?.captionTracks || [];
  const track = tracks.find(t => t.languageCode?.startsWith('en')) || tracks[0];
  facts.captions = track ? (track.kind === 'asr' ? 'automatic' : 'written') + ' ' + track.languageCode : 'none';
  if (track) {
    const text = await page.evaluate(async url => {
      const r = await fetch(url + '&fmt=json3');
      if (!r.ok) return null;
      const j = await r.json().catch(() => null);
      if (!j) return null;
      return j.events.filter(e => e.segs).map(e => `[${(e.tStartMs / 1000).toFixed(1)}] ` + e.segs.map(s => s.utf8).join('').trim()).filter(l => l.length > 8).join('\n');
    }, track.baseUrl).catch(() => null);
    if (text) fs.writeFileSync(path.join(outDir, 'captions.txt'), text);
    else facts.captions += ' (could not be read)';
  }

  // Preview strips: spec is "baseUrl|level0|level1|...", each level "w#h#count#cols#rows#interval#name#sigh".
  const spec = pr.storyboards?.playerStoryboardSpecRenderer?.spec;
  facts.previewFrames = 0;
  if (spec) {
    const parts = spec.split('|');
    const level = parts.length - 2;
    const [w, h, count, cols, rows, interval, name, sigh] = parts[parts.length - 1].split('#');
    const perSheet = cols * rows, sheets = Math.ceil(count / perSheet);
    facts.previewFrames = Number(count);
    facts.previewSize = `${w}x${h}`;
    facts.previewEverySeconds = Number(interval) / 1000 || (facts.seconds / count);
    for (let i = 0; i < Math.min(sheets, 40); i++) {
      const url = parts[0].replace('$L', level).replace('$N', name.replace('$M', i)) + '&sigh=' + sigh;
      const bytes = await page.evaluate(async u => {
        const r = await fetch(u);
        if (!r.ok) return null;
        return Array.from(new Uint8Array(await r.arrayBuffer()));
      }, url).catch(() => null);
      if (bytes) fs.writeFileSync(path.join(outDir, `preview-${String(i).padStart(2, '0')}.jpg`), Buffer.from(bytes));
      else { facts.previewFrames = `could not fetch sheet ${i}`; break; }
    }
  }
  fs.writeFileSync(path.join(outDir, 'facts.json'), JSON.stringify(facts, null, 1));
  await browser.close();
  const { description, ...short } = facts;
  console.log(JSON.stringify(short, null, 1));
}

async function play(id, outDir, every = 1, start = 0, end = Infinity) {
  fs.mkdirSync(outDir, { recursive: true });
  const { browser, page } = await open(`https://www.youtube.com/embed/${id}?autoplay=1&mute=1&controls=0&start=${Math.floor(start)}`);
  const failed = new Set();
  page.on('requestfailed', r => { try { failed.add(new URL(r.url()).hostname); } catch {} });
  const video = page.locator('video').first();
  await video.waitFor({ timeout: 30000 });
  await page.evaluate(() => { const v = document.querySelector('video'); v.muted = true; v.play().catch(() => {}); });
  await page.waitForTimeout(5000);
  const state = () => page.evaluate(() => { const v = document.querySelector('video'); return { t: v.currentTime, d: v.duration, ready: v.readyState, w: v.videoWidth }; });
  let s = await state();
  if (!s.w || s.ready < 2) {
    await page.screenshot({ path: path.join(outDir, 'player.png') });
    await browser.close();
    throw new Error('the video did not start. Hosts refused: ' + ([...failed].filter(h => /googlevideo|youtube/.test(h)).join(', ') || 'none seen') + ' (see player.png)');
  }
  const stop = Math.min(end, s.d);
  let n = 0;
  // Step through by seeking while paused, so every frame is sharp and none is skipped.
  await page.evaluate(() => document.querySelector('video').pause());
  for (let t = start; t <= stop && n < 600; t += every) {
    await page.evaluate(time => new Promise(done => { const v = document.querySelector('video'); v.addEventListener('seeked', done, { once: true }); v.currentTime = time; setTimeout(done, 4000); }), t);
    await page.waitForTimeout(120);
    await video.screenshot({ path: path.join(outDir, `t${t.toFixed(2).padStart(8, '0')}.jpg`), type: 'jpeg', quality: 80 });
    n++;
  }
  await browser.close();
  console.log(`${n} frames, ${every}s apart, from ${start}s to ${stop.toFixed(1)}s, picture ${s.w} wide`);
}

const [mode, a, b, c, d, e] = process.argv.slice(2);
const run = mode === 'search' ? search(a) : mode === 'stills' ? stills(a, b) : mode === 'look' ? look(a, b) : mode === 'play' ? play(a, b, Number(c) || 1, Number(d) || 0, e ? Number(e) : Infinity) : Promise.reject(new Error('usage: see the top of this file'));
run.catch(err => { console.error('ERROR: ' + err.message); process.exit(1); });
