//
//  Network.swift
//  Meals_Type_Project
//
//  Created by Manisha Sinha on 19/06/26.
//

import Foundation

protocol NetworkServiceProtocol {
    func fetchNetworkRequest<T: Decodable>(endPoint: String) async throws -> T
}

class NetworkServiceManager: NetworkServiceProtocol {
    private let session: URLSession
    
    init(session: URLSession = .shared){
        self.session = session
    }
    
    func fetchNetworkRequest<T: Decodable>(endPoint: String) async throws -> T {
        let baseUrl = "https://www.themealdb.com/"
        let urlString = "\(baseUrl)\(endPoint)"
        
        guard let urlRequest = URL(string: urlString) else {
            throw NetworkError.invalidURL
        }
        let request = URLRequest(url: urlRequest)
        APILogger.logRequest(request)
        
        let (data, response) = try await self.session.data(for: request)
        
        APILogger.logResponse(data: data, response: response)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.serverError(httpResponse.statusCode)
        }
        
        do {
            let jsonResult = try JSONDecoder().decode(T.self, from: data)
            return jsonResult
        }
        catch {
            throw NetworkError.decodingFailed
        }
    }
}
