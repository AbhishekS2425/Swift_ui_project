//
//  Enums.swift
//  Meals_Type_Project
//
//  Created by Manisha Sinha on 19/06/26.
//

import Foundation

enum NetworkError: LocalizedError, Equatable {
    case invalidURL
    case invalidResponse
    case decodingFailed
    case serverError(Int)
    case noData
    case encodingFailed
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .invalidResponse:
            return "Invalid response received from server"
        case .decodingFailed:
            return "Failed to decode response"
        case .serverError(let code):
            return "Server returned status code \(code)"
        case .noData:
            return "No data returned from server"
        case .encodingFailed:
            return "Failed to encode data"
        }
    }
}

enum APILogger {
    
    static func logRequest(_ request: URLRequest) {
        print("\n ===== API REQUEST =====")
        
        if let url = request.url?.absoluteString {
            print("URL:", url)
        }
        
        print("Method:", request.httpMethod ?? "GET")
        
        if let headers = request.allHTTPHeaderFields {
            print("Headers:", headers)
        }
        
        if let body = request.httpBody,
           let bodyString = String(data: body, encoding: .utf8) {
            print("📦 Payload:", bodyString)
        }
    }
    
    static func logResponse(data: Data?, response: URLResponse?, error: Error? = nil) {
        print("\n ===== API RESPONSE =====")
        
        if let httpResponse = response as? HTTPURLResponse {
            print("📊 Status Code:", httpResponse.statusCode)
        }
        
        if let error = error {
            print("Error:", error.localizedDescription)
        }
        
        if let data = data,
           let json = String(data: data, encoding: .utf8) {
            print("Response Body:\n", json)
        }
        
        print("=======================\n")
    }
}

enum CardType {
    case visa, mastercard, amex, generic
    var icon: String {
        switch self {
        case .visa:       return "v.circle.fill"
        case .mastercard: return "m.circle.fill"
        case .amex:       return "a.circle.fill"
        case .generic:    return "creditcard.fill"
        }
    }
    var label: String {
        switch self {
        case .visa:       return "VISA"
        case .mastercard: return "Mastercard"
        case .amex:       return "Amex"
        case .generic:    return "Card"
        }
    }
}

enum PaymentMethod: String, CaseIterable, Identifiable {
    case card   = "Credit / Debit Card"
    case upi    = "UPI"
    case wallet = "Wallet"
    var id: String { rawValue }
    var icon: String {
        switch self {
        case .card:   return "creditcard"
        case .upi:    return "qrcode"
        case .wallet: return "wallet.bifold"
        }
    }
}
