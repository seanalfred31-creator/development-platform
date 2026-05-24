import Foundation
import NIOCore
import NIOPosix

public class HTTPClient {
    public init() {}
    
    public func fetch(url: String) async throws -> String {
        guard let url = URL(string: url) else {
            throw HTTPError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw HTTPError.invalidResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw HTTPError.httpError(statusCode: httpResponse.statusCode)
        }
        
        guard let result = String(data: data, encoding: .utf8) else {
            throw HTTPError.decodingError
        }
        
        return result
    }
    
    public func fetchJSON<T: Decodable>(url: String, as type: T.Type) async throws -> T {
        guard let url = URL(string: url) else {
            throw HTTPError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw HTTPError.invalidResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw HTTPError.httpError(statusCode: httpResponse.statusCode)
        }
        
        let decoder = JSONDecoder()
        return try decoder.decode(T.self, from: data)
    }
}

public enum HTTPError: Error {
    case invalidURL
    case invalidResponse
    case httpError(statusCode: Int)
    case decodingError
}
