//
//  PaymentModel.swift
//  Meals_Type_Project
//
//  Created by Manisha Sinha on 12/07/26.
//

import Foundation

// MARK: - Card Model
struct CardModel {
    var cardholderName: String
    var cardNumber: String
    var expiryDate: String
    var cvv: String
    
    var maskedNumber: String {
        let digits = cardNumber.filter { $0.isNumber }
        guard digits.count >= 4 else { return "**** **** **** ****" }
        let last4 = String(digits.suffix(4))
        return "**** **** **** \(last4)"
    }
    
    var formattedNumber: String {
        let digits = cardNumber.filter { $0.isNumber }
        var result = ""
        for (i, char) in digits.enumerated() {
            if i > 0 && i % 4 == 0 { result += " " }
            result += String(char)
        }
        return result
    }
    
    var cardType: CardType {
        let digits = cardNumber.filter { $0.isNumber }
        if digits.hasPrefix("4") { return .visa }
        if digits.hasPrefix("5") || digits.hasPrefix("2") { return .mastercard }
        if digits.hasPrefix("3") { return .amex }
        return .generic
    }
}

// MARK: - Order Summary Model
struct OrderSummaryModel {
    var items: [OrderLineItem]
    var deliveryFee: Double
    var discountCode: String?
    var discountAmount: Double
    
    var subtotal: Double { items.reduce(0) { $0 + $1.subtotal } }
    var total: Double { subtotal + deliveryFee - discountAmount }
    
    var formattedSubtotal: String   { format(subtotal) }
    var formattedDelivery: String   { deliveryFee == 0 ? "FREE" : format(deliveryFee) }
    var formattedDiscount: String   { discountAmount > 0 ? "-\(format(discountAmount))" : "$0.00" }
    var formattedTotal: String      { format(total) }
    
    private func format(_ value: Double) -> String {
        String(format: "$%.2f", value)
    }
}

struct OrderLineItem: Identifiable {
    let id: UUID = UUID()
    let name: String
    let price: Double
    let quantity: Int
    var subtotal: Double { price * Double(quantity) }
}

// MARK: - Payment Result
struct PaymentResult {
    let transactionID: String
    let amount: Double
    let cardMasked: String
    let date: Date
    
    var formattedAmount: String { String(format: "$%.2f", amount) }
    var formattedDate: String {
        let f = DateFormatter()
        f.dateStyle = .medium
        f.timeStyle = .short
        return f.string(from: date)
    }
}

