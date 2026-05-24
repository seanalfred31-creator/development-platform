import XCTest
@testable import Core

final class PlatformTests: XCTestCase {
    func testCurrentPlatform() {
        let platform = Platform.current
        XCTAssertNotEqual(platform, .unknown)
    }
    
    func testPlatformName() {
        let platform = Platform.current
        XCTAssertFalse(platform.name.isEmpty)
    }
    
    func testPlatformEmoji() {
        let platform = Platform.current
        XCTAssertFalse(platform.emoji.isEmpty)
    }
    
    func testSystemInfo() {
        let systemInfo = SystemInfo()
        XCTAssertGreaterThan(systemInfo.processInfo.processorCount, 0)
        XCTAssertGreaterThan(systemInfo.memoryInfo.physicalMemory, 0)
    }
    
    func testFileOperations() throws {
        let fm = FileManager.default
        let testFile = "test-file.txt"
        let testContent = "Hello, Swift!"
        
        try fm.createFile(at: testFile, contents: testContent)
        let readContent = try fm.readFile(at: testFile)
        XCTAssertEqual(readContent, testContent)
        
        try fm.deleteFile(at: testFile)
    }
}
