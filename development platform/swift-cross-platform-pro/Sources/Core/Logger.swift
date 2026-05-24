import Foundation
import Logging

public class AppLogger {
    public static let shared = AppLogger()
    private var logger: Logger
    
    private init() {
        LoggingSystem.bootstrap { label in
            var handler = StreamLogHandler.standardOutput(label: label)
            handler.logLevel = .info
            return handler
        }
        logger = Logger(label: "com.crossplatform.app")
    }
    
    public func info(_ message: String) {
        logger.info("\(message)")
    }
    
    public func warning(_ message: String) {
        logger.warning("\(message)")
    }
    
    public func error(_ message: String) {
        logger.error("\(message)")
    }
    
    public func debug(_ message: String) {
        logger.debug("\(message)")
    }
    
    public func setLevel(_ level: Logger.Level) {
        logger.logLevel = level
    }
}
