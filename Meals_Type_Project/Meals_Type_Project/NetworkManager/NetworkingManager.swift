//
//  NetworkingManager.swift
//  Meals_Type_Project
//
//  Created by Manisha Sinha on 20/06/26.
//

import Foundation

protocol NetworkingManagerProtocol {
    func networkRequest<T: Decodable>(urn: String, completion: @escaping (Result<T, Error>) -> Void)
}

class NetworkingManager: NetworkingManagerProtocol {
    private let session: URLSession
    
    init(session: URLSession = .shared){
        self.session = session
    }
    
    func networkRequest<T: Decodable>(urn: String, completion: @escaping (Result<T, Error>) -> Void) {
        
        let baseUrl = "https://www.themealdb.com/"
        let urlReuest = "\(baseUrl)\(urn)"
        guard let url = URL(string: urlReuest) else {
            return completion(.failure(URLError(.badURL)))
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        APILogger.logRequest(request)
        
        let urlTask = self.session.dataTask(with: request, completionHandler: { (data, response, error) in
            APILogger.logResponse(data: data, response: response, error: error)
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let httpResponse = response as? HTTPURLResponse, (200...299).contains(httpResponse.statusCode) else {
                completion(.failure(URLError(.badServerResponse)))
                return
            }
            
            guard let data = data else {
                completion(.failure(URLError(.badServerResponse)))
                return
            }
            
            do {
                let jsonResult = try JSONDecoder().decode(T.self, from: data)
                return completion(.success(jsonResult))
            }
            catch {
                return completion(.failure(error))
            }
        })
        urlTask.resume()
    }
}
