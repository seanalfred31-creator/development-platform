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
}
