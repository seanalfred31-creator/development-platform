import Foundation

public extension FileManager {
    func listFiles(at path: String, recursive: Bool = false) throws -> [FileInfo] {
        let url = URL(fileURLWithPath: path)
        
        if recursive {
            return try listFilesRecursive(at: url)
        } else {
            let contents = try contentsOfDirectory(at: url, includingPropertiesForKeys: [.fileSizeKey, .isDirectoryKey])
            return try contents.map { try FileInfo(url: $0) }
        }
    }
    
    private func listFilesRecursive(at url: URL) throws -> [FileInfo] {
        var results: [FileInfo] = []
        
        if let enumerator = enumerator(at: url, includingPropertiesForKeys: [.fileSizeKey, .isDirectoryKey]) {
            for case let fileURL as URL in enumerator {
                results.append(try FileInfo(url: fileURL))
            }
        }
        
        return results
    }
    
    func createFile(at path: String, contents: String) throws {
        let url = URL(fileURLWithPath: path)
        try contents.write(to: url, atomically: true, encoding: .utf8)
    }
    
    func readFile(at path: String) throws -> String {
        let url = URL(fileURLWithPath: path)
        return try String(contentsOf: url, encoding: .utf8)
    }
    
    func copyFile(from source: String, to destination: String) throws {
        let sourceURL = URL(fileURLWithPath: source)
        let destURL = URL(fileURLWithPath: destination)
        try copyItem(at: sourceURL, to: destURL)
    }
    
    func deleteFile(at path: String) throws {
        let url = URL(fileURLWithPath: path)
        try removeItem(at: url)
    }
    
    func fileSize(at path: String) throws -> UInt64 {
        let url = URL(fileURLWithPath: path)
        let attributes = try attributesOfItem(atPath: url.path)
        return attributes[.size] as? UInt64 ?? 0
    }
}

public struct FileInfo {
    public let name: String
    public let path: String
    public let size: UInt64
    public let isDirectory: Bool
    
    init(url: URL) throws {
        self.name = url.lastPathComponent
        self.path = url.path
        
        let resourceValues = try url.resourceValues(forKeys: [.fileSizeKey, .isDirectoryKey])
        self.size = UInt64(resourceValues.fileSize ?? 0)
        self.isDirectory = resourceValues.isDirectory ?? false
    }
    
    public var sizeFormatted: String {
        let formatter = ByteCountFormatter()
        formatter.allowedUnits = [.useKB, .useMB, .useGB]
        formatter.countStyle = .file
        return formatter.string(fromByteCount: Int64(size))
    }
}
