import Foundation
import ArgumentParser
import Logging
import Core

@main
struct CrossPlatformPro: AsyncParsableCommand {
    static let configuration = CommandConfiguration(
        commandName: "cross-platform-pro",
        abstract: "Advanced cross-platform Swift application with networking, logging, and more",
        subcommands: [
            Info.self,
            FileOps.self,
            Network.self,
            HTTP.self,
            Process.self,
            Benchmark.self
        ],
        defaultSubcommand: Info.self
    )
}

struct Info: ParsableCommand {
    static let configuration = CommandConfiguration(
        abstract: "Display detailed system information"
    )
    
    @Flag(name: .shortAndLong, help: "Output as JSON")
    var json: Bool = false
    
    func run() {
        let systemInfo = SystemInfo()
        
        if json {
            print(systemInfo.toJSON())
        } else {
            systemInfo.printInfo()
        }
    }
}

struct FileOps: ParsableCommand {
    static let configuration = CommandConfiguration(
        abstract: "Advanced file operations"
    )
    
    @Option(name: .shortAndLong, help: "Directory to list")
    var path: String = "."
    
    @Flag(name: .shortAndLong, help: "Recursive listing")
    var recursive: Bool = false
    
    @Flag(name: .shortAndLong, help: "Create a test file")
    var create: Bool = false
    
    @Option(help: "Copy file from source to destination")
    var copy: String?
    
    @Option(help: "Destination for copy operation")
    var to: String?
    
    func run() throws {
        let fm = FileManager.default
        let logger = AppLogger.shared
        
        if create {
            let testFile = "test-\(Platform.current.name)-\(Date().timeIntervalSince1970).txt"
            let content = """
            Created on \(Platform.current.name)
            Date: \(Date())
            Architecture: \(SystemInfo().architecture)
            """
            try fm.createFile(at: testFile, contents: content)
            logger.info("✅ Created file: \(testFile)")
        }
        
        if let source = copy, let destination = to {
            try fm.copyFile(from: source, to: destination)
            logger.info("✅ Copied \(source) to \(destination)")
        }
        
        logger.info("📁 Files in '\(path)':")
        let files = try fm.listFiles(at: path, recursive: recursive)
        
        for file in files.prefix(50) {
            let icon = file.isDirectory ? "📁" : "📄"
            print("  \(icon) \(file.name) (\(file.sizeFormatted))")
        }
        
        if files.count > 50 {
            print("  ... and \(files.count - 50) more files")
        }
    }
}

struct Network: ParsableCommand {
    static let configuration = CommandConfiguration(
        abstract: "Network connectivity information"
    )
    
    @Flag(name: .shortAndLong, help: "Monitor network changes")
    var monitor: Bool = false
    
    func run() {
        let networkMonitor = NetworkMonitor()
        let logger = AppLogger.shared
        
        logger.info("🌐 Network Status:")
        logger.info("  Connected: \(networkMonitor.isConnected ? "✅" : "❌")")
        logger.info("  Connection Type: \(networkMonitor.getConnectionType())")
        
        if monitor {
            logger.info("\n👀 Monitoring network changes (Press Ctrl+C to stop)...")
            
            networkMonitor.startMonitoring { isConnected in
                if isConnected {
                    logger.info("✅ Network connected")
                } else {
                    logger.warning("❌ Network disconnected")
                }
            }
            
            RunLoop.main.run()
        }
    }
}

struct HTTP: AsyncParsableCommand {
    static let configuration = CommandConfiguration(
        abstract: "HTTP client operations"
    )
    
    @Argument(help: "URL to fetch")
    var url: String
    
    @Flag(name: .shortAndLong, help: "Parse as JSON")
    var json: Bool = false
    
    func run() async throws {
        let client = HTTPClient()
        let logger = AppLogger.shared
        
        logger.info("🌐 Fetching: \(url)")
        
        let result = try await client.fetch(url: url)
        
        if json {
            if let data = result.data(using: .utf8),
               let jsonObject = try? JSONSerialization.jsonObject(with: data),
               let prettyData = try? JSONSerialization.data(withJSONObject: jsonObject, options: .prettyPrinted),
               let prettyString = String(data: prettyData, encoding: .utf8) {
                print(prettyString)
            } else {
                print(result)
            }
        } else {
            print(result)
        }
    }
}

struct Process: ParsableCommand {
    static let configuration = CommandConfiguration(
        abstract: "Run system commands"
    )
    
    @Argument(help: "Command to run")
    var command: String
    
    @Argument(help: "Command arguments")
    var arguments: [String] = []
    
    func run() throws {
        let runner = ProcessRunner()
        let logger = AppLogger.shared
        
        logger.info("🚀 Running: \(command) \(arguments.joined(separator: " "))")
        
        let output = try runner.run(command: command, arguments: arguments)
        print(output)
    }
}

struct Benchmark: ParsableCommand {
    static let configuration = CommandConfiguration(
        abstract: "Run performance benchmarks"
    )
    
    func run() {
        let logger = AppLogger.shared
        logger.info("⚡ Running benchmarks...")
        
        // File I/O benchmark
        let fileStart = Date()
        let testData = String(repeating: "Swift is awesome! ", count: 10000)
        let testFile = "benchmark-test.txt"
        
        do {
            try FileManager.default.createFile(at: testFile, contents: testData)
            _ = try FileManager.default.readFile(at: testFile)
            try FileManager.default.deleteFile(at: testFile)
            
            let fileTime = Date().timeIntervalSince(fileStart)
            logger.info("📄 File I/O: \(String(format: "%.3f", fileTime * 1000))ms")
        } catch {
            logger.error("File I/O benchmark failed: \(error)")
        }
        
        // CPU benchmark
        let cpuStart = Date()
        var sum = 0
        for i in 0..<1_000_000 {
            sum += i
        }
        let cpuTime = Date().timeIntervalSince(cpuStart)
        logger.info("⚙️  CPU (1M iterations): \(String(format: "%.3f", cpuTime * 1000))ms")
        
        // Memory allocation benchmark
        let memStart = Date()
        var arrays: [[Int]] = []
        for _ in 0..<1000 {
            arrays.append(Array(0..<1000))
        }
        let memTime = Date().timeIntervalSince(memStart)
        logger.info("💾 Memory (1M allocations): \(String(format: "%.3f", memTime * 1000))ms")
        
        logger.info("✅ Benchmarks complete!")
    }
}
