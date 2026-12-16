import Foundation

// Runs a filmed set through the same pose and rep-counting code as the iPhone
// app, and writes an annotated video, a JSON report and a hip-height trace.
//
//   ClipAnalyzer <video file> <output dir>
//   ClipAnalyzer --selftest <output dir>     (blank clip; proves Vision runs on this machine)

let arguments = CommandLine.arguments
guard arguments.count == 3 else {
    FileHandle.standardError.write(Data("usage: ClipAnalyzer <video|--selftest> <output-dir>\n".utf8))
    exit(64)
}
let outputDirectory = URL(fileURLWithPath: arguments[2])
do {
    try FileManager.default.createDirectory(at: outputDirectory, withIntermediateDirectories: true)
    let selfTest = arguments[1] == "--selftest"
    let input: URL
    if selfTest {
        input = outputDirectory.appendingPathComponent("selftest-input.mp4")
        try await makeBlankVideo(at: input)
    } else {
        input = URL(fileURLWithPath: arguments[1])
    }
    let report = try await analyze(input, into: outputDirectory)
    print(report.summaryText)
    if selfTest, report.visionErrorFrames > 0 {
        FileHandle.standardError.write(Data("selftest failed: Vision could not run on this machine\n".utf8))
        exit(2)
    }
} catch {
    FileHandle.standardError.write(Data("error: \(error)\n".utf8))
    exit(1)
}
