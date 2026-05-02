//
//  ApiService.swift
//  MarysCookBook
//
//  Created by Maryam Khursheed on 2025-10-28.
//


import Foundation

final class NetworkManager {
    static let shared = NetworkManager()
    private init() {}

    enum NetworkError: Error {
        case invalidURL
        case invalidResponse
        case serverError(Int)
        case decodingError
    }

    // Generic GET request
    func get<T: Decodable>(
        _ urlString: String,
        responseType: T.Type
    ) async throws -> T {
        
        // 1. Validate URL
        guard let url = URL(string: urlString) else {
            throw NetworkError.invalidURL
        }
        
        // 2. Perform request
        let (data, response) = try await URLSession.shared.data(from: url)
        
        // 3. Validate response
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        
        guard 200..<300 ~= httpResponse.statusCode else {
            throw NetworkError.serverError(httpResponse.statusCode)
        }
        
        // 4. Decode JSON
        do {
            print(String(data: data, encoding: .utf8) ?? "Invalid data")
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            throw NetworkError.decodingError
        }
    }
}
