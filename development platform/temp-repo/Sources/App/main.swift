import Foundation
import ArgumentParser
import Core

@main
struct CrossPlatformApp: ParsableCommand {
    static let configuration = CommandConfiguration(
        commandName: "cross-platform",
        abstract: "A cross-platform Swift application",
        subcommands: [Info.self, FileOps.self, Echo.self],
        defaultSubcommand: Info.self
    )
}

struct Info: ParsableCommand {
    static let configuration = CommandConfiguration(
        abstract: "Display system information"
    )
    
    func run() {
        let systemInfo = SystemInfo()
        systemInfo.printInfo()
    }
}

struct FileOps: ParsableCommand {
    static let configuration = CommandConfiguration(
        abstract: "File operations demo"
    )
    
    @Option(name: .shortAndLong, help: "Directory to list")
    var path: String = "."
    
    @Flag(name: .shortAndLong, help: "Create a test file")
    var create: Bool = false
    
    func run() throws {
        let fm = FileManager.default
        
        if create {
            let testFile = "test-\(Platform.current.name).txt"
            let content = "Created on \(Platform.current.name) at \(Date())"
            try fm.createFile(at: testFile, contents: content)
            print("✅ Created file: \(testFile)")
        }
        
        print("\n📁 Files in '\(path)':")
        let files = try fm.listFiles(at: path)
        for file in files {
            print("  • \(file)")
        }
    }
}

struct Echo: ParsableCommand {
    static let configuration = CommandConfiguration(
        abstract: "Echo text with platform info"
    )
    
    @Argument(help: "Text to echo")
    var text: String
    
    @Flag(name: .shortAndLong, help: "Convert to uppercase")
    var uppercase: Bool = false
    
    func run() {
        var output = text
        if uppercase {
            output = output.uppercased()
        }
        print("\(Platform.current.emoji) \(output)")
    }
}
