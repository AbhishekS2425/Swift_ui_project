//
//  PaymentViewModel.swift
//  Meals_Type_Project
//
//  Created by Manisha Sinha on 12/07/26.
//

import Foundation
import SwiftUI


@Observable
class PaymentViewModel {
    
    var cardholderName: String = ""
    var cardNumber: String = ""
    var expiryDate: String = ""
    var cvv: String = ""
    var isFlipped: Bool = false
    var saveCard: Bool = true
    
    var promoCode: String = ""
    var promoApplied: Bool = false
    var promoError: String = ""
    
    var isProcessing: Bool = false
    var paymentResult: PaymentResult? = nil
    var showSuccess: Bool = false
    var selectedPaymentMethod: PaymentMethod = .card
    
    var isCardNameValid: Bool  { cardholderName.trimmingCharacters(in: .whitespaces).count >= 3 }
    
    var isCardNumberValid: Bool { cardNumber.filter { $0.isNumber }.count >= 16 }
    var isExpiryValid: Bool {
        let parts = expiryDate.split(separator: "/")
        guard parts.count == 2,
              let month = Int(parts[0]), let year = Int(parts[1]),
              month >= 1, month <= 12 else { return false }
        let currentYear = Calendar.current.component(.year, from: Date()) % 100
        let currentMonth = Calendar.current.component(.month, from: Date())
        if year < currentYear { return false }
        if year == currentYear && month < currentMonth { return false }
        return true
    }
    var isCVVValid: Bool { cvv.filter { $0.isNumber }.count >= 3 }
    
    var isCardFormValid: Bool {
        isCardNameValid && isCardNumberValid && isExpiryValid && isCVVValid
    }
    
    var canProceed: Bool {
        switch selectedPaymentMethod {
        case .card: return isCardFormValid
        case .upi, .wallet: return true
        }
    }
    
    func formatCardNumber(_ raw: String) -> String {
        let digits = raw.filter { $0.isNumber }.prefix(16)
        var result = ""
        for (i, ch) in digits.enumerated() {
            if i > 0 && i % 4 == 0 { result += " " }
            result += String(ch)
        }
        return result
    }
    
    func formatExpiry(_ raw: String) -> String {
        let digits = raw.filter { $0.isNumber }.prefix(4)
        if digits.count <= 2 { return String(digits) }
        return String(digits.prefix(2)) + "/" + String(digits.dropFirst(2))
    }

    static func demoItems() -> [OrderLineItem] {
        [
            OrderLineItem(name: "Wireless Headphones", price: 79.99, quantity: 1),
            OrderLineItem(name: "Smart Watch Pro",     price: 199.99, quantity: 1),
            OrderLineItem(name: "Yoga Mat Premium",    price: 34.99,  quantity: 2),
        ]
    }
}
