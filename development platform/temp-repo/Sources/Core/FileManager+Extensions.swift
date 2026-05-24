import Foundation

public extension FileManager {
    func listFiles(at path: String) throws -> [String] {
        let url = URL(fileURLWithPath: path)
        let contents = try contentsOfDirectory(at: url, includingPropertiesForKeys: nil)
        return contents.map { $0.lastPathComponent }
    }
    
    func createFile(at path: String, contents: String) throws {
        let url = URL(fileURLWithPath: path)
        try contents.write(to: url, atomically: true, encoding: .utf8)
    }
    
    func readFile(at path: String) throws -> String {
        let url = URL(fileURLWithPath: path)
        return try String(contentsOf: url, encoding: .utf8)
    }
}
