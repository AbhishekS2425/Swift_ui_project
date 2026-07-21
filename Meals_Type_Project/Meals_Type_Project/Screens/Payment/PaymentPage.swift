//
//  PaymentPage.swift
//  Meals_Type_Project
//
//  Created by Manisha Sinha on 12/07/26.
//

import SwiftUI

struct PaymentPage: View {
    @State var viewModel: PaymentViewModel = PaymentViewModel()
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            VStack {
                CustomAppBar(showleftBtn: true, title: "Payment", showTralingBtn: false)
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 24) {
                        if viewModel.selectedPaymentMethod == .card {
                            VStack(spacing: 20) {
                                CardPreviewView(viewModel: viewModel)
                                    .frame(height: 200)
                                    .padding(.horizontal)
                                
                                VStack(alignment: .leading, spacing: 6){
                                    Label("Card HolderName", systemImage:  "person")
                                        .font(.system(size: 14, weight: .semibold))
                                        .foregroundColor(.primary)
                                    
                                    HStack{
                                        TextField("John", text: $viewModel.cardholderName)
                                            .keyboardType(.default)
                                    }
                                    .padding(.vertical, 10)
                                    .padding(.horizontal, 16)
                                    .cardStyle()
                                }
                                
                                VStack(alignment: .leading, spacing: 6) {
                                    Label("Card Number", systemImage: "creditcard")
                                        .font(.system(size: 14, weight: .semibold))
                                        .foregroundColor(.primary)
                                    
                                    HStack {
                                        TextField("0000 0000 0000 0000", text: Binding(
                                            get: { viewModel.cardNumber },
                                            set: { viewModel.cardNumber = viewModel.formatCardNumber($0) }
                                        ))
                                        .keyboardType(.numberPad)
                                        
                                        Image(systemName: CardModel(
                                            cardholderName: "", cardNumber: viewModel.cardNumber,
                                            expiryDate: "", cvv: ""
                                        ).cardType.icon)
                                        .foregroundStyle(Color.indigo)
                                    }
                                    .padding(.vertical, 10)
                                    .padding(.horizontal, 16)
                                    .cardStyle()
                                }
                                
                                HStack(spacing: 12) {
                                    // Expiry
                                    VStack(alignment: .leading, spacing: 6) {
                                        Label("Expiry", systemImage: "calendar")
                                            .font(.system(size: 14, weight: .semibold))
                                            .foregroundColor(.primary)
                                        TextField("MM/YY", text: Binding(
                                            get: { viewModel.expiryDate },
                                            set: { viewModel.expiryDate = viewModel.formatExpiry($0) }
                                        ))
                                        .keyboardType(.numberPad)
                                        .padding(.vertical, 10)
                                        .padding(.horizontal, 16)
                                        .cardStyle()
                                    }
                                    
                                    // CVV
                                    VStack(alignment: .leading, spacing: 6) {
                                        Label("CVV", systemImage: "lock")
                                            .font(.system(size: 14, weight: .semibold))
                                            .foregroundColor(.primary)
                                        SecureField("•••", text: $viewModel.cvv)
                                            .keyboardType(.numberPad)
                                            .onChange(of: viewModel.cvv) { _, new in
                                                if new.count > 4 { viewModel.cvv = String(new.prefix(4)) }
                                                viewModel.isFlipped = !new.isEmpty
                                            }
                                            .padding(.vertical, 10)
                                            .padding(.horizontal, 16)
                                            .cardStyle()
                                    }
                                }
                            }
                        }
                    }
                    .padding(.top, 20)
                    .padding(.leading, 20)
                    .padding(.trailing, 20)
                }
            }
            .appGradientBackground()
            .appGradientBackground(AppGradient.diagonal)
        }
        .navigationBarHidden(true)
    }
    
    func fieldBorder(isValid: Bool) -> Color {
        isValid ? Color.clear : Color.red.opacity(0.5)
    }
}

#Preview {
    PaymentPage(viewModel: PaymentViewModel())
}

struct CardPreviewView: View {
    @Bindable var viewModel: PaymentViewModel
    
    var cardModel: CardModel {
        CardModel(cardholderName: viewModel.cardholderName,
                  cardNumber: viewModel.cardNumber,
                  expiryDate: viewModel.expiryDate,
                  cvv: viewModel.cvv)
    }
    
    var body: some View {
        ZStack {
            // Front
            CardFrontView(card: cardModel)
                .rotation3DEffect(
                    .degrees(viewModel.isFlipped ? 180 : 0),
                    axis: (x: 0, y: 1, z: 0)
                )
                .opacity(viewModel.isFlipped ? 0 : 1)
            
            // Back
            CardBackView(card: cardModel)
                .rotation3DEffect(
                    .degrees(viewModel.isFlipped ? 0 : -180),
                    axis: (x: 0, y: 1, z: 0)
                )
                .opacity(viewModel.isFlipped ? 1 : 0)
        }
        .animation(.spring(response: 0.5), value: viewModel.isFlipped)
        .onTapGesture { viewModel.isFlipped.toggle() }
    }
}

struct CardFrontView: View {
    let card: CardModel
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            RoundedRectangle(cornerRadius: 22)
                .fill(
                    LinearGradient(
                        colors: [Color.indigo, Color.purple.opacity(0.8)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
            
            // Decorative circles
            Circle()
                .fill(.white.opacity(0.1))
                .frame(width: 180, height: 180)
                .offset(x: 160, y: -60)
            Circle()
                .fill(.white.opacity(0.07))
                .frame(width: 130, height: 130)
                .offset(x: -40, y: 100)
            
            VStack(alignment: .leading, spacing: 0) {
                // Top row
                HStack {
                    Image(systemName: "wifi")
                        .rotationEffect(.degrees(90))
                        .font(.title2)
                        .foregroundStyle(.white.opacity(0.8))
                    Spacer()
                    Text(card.cardType.label)
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundStyle(.white)
                }
                
                Spacer()
                
                // Chip
                RoundedRectangle(cornerRadius: 5)
                    .fill(Color.yellow.opacity(0.8))
                    .frame(width: 42, height: 32)
                    .overlay(
                        RoundedRectangle(cornerRadius: 3)
                            .stroke(Color.yellow.opacity(0.4), lineWidth: 1)
                            .padding(4)
                    )
                
                Spacer()
                
                // Card number
                Text(card.formattedNumber.isEmpty ? "**** **** **** ****" : card.formattedNumber)
                    .font(.system(size: 20, weight: .medium, design: .monospaced))
                    .foregroundStyle(.white)
                    .tracking(2)
                
                Spacer()
                
                // Bottom row
                HStack(alignment: .bottom) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("CARDHOLDER")
                            .font(.system(size: 9))
                            .foregroundStyle(.white.opacity(0.6))
                        Text(card.cardholderName.isEmpty ? "YOUR NAME" : card.cardholderName.uppercased())
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .foregroundStyle(.white)
                            .lineLimit(1)
                    }
                    Spacer()
                    VStack(alignment: .trailing, spacing: 2) {
                        Text("EXPIRES")
                            .font(.system(size: 9))
                            .foregroundStyle(.white.opacity(0.6))
                        Text(card.expiryDate.isEmpty ? "MM/YY" : card.expiryDate)
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .foregroundStyle(.white)
                    }
                }
            }
            .padding(22)
        }
        .shadow(color: Color.indigo.opacity(0.4), radius: 16, x: 0, y: 8)
    }
}

struct CardBackView: View {
    let card: CardModel
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            RoundedRectangle(cornerRadius: 22)
                .fill(
                    LinearGradient(
                        colors: [Color.purple.opacity(0.8), Color.indigo],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
            
            VStack(spacing: 0) {
                // Magnetic stripe
                Rectangle()
                    .fill(Color.black.opacity(0.7))
                    .frame(height: 48)
                    .padding(.top, 28)
                
                Spacer()
                
                // CVV band
                HStack {
                    Rectangle()
                        .fill(.white.opacity(0.9))
                        .frame(height: 40)
                        .overlay(
                            HStack {
                                Spacer()
                                Text(card.cvv.isEmpty ? "CVV" : card.cvv)
                                    .font(.system(size: 16, weight: .bold, design: .monospaced))
                                    .foregroundStyle(.black)
                                    .padding(.trailing, 12)
                            }
                        )
                }
                .padding(.horizontal, 16)
                
                Spacer()
                
                Text("Tap to flip back")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.5))
                    .padding(.bottom, 16)
            }
        }
        .shadow(color: Color.purple.opacity(0.4), radius: 16, x: 0, y: 8)
    }
}
