//
//  SucessView.swift
//  Meals_Type_Project
//
//  Created by Manisha Sinha on 28/06/26.
//

import SwiftUI

struct SuccessView: View {

    @Environment(\.dismiss) private var dismiss
    @State private var scale: CGFloat = 0.2
    @State private var opacity = 0.0
    @State private var rotation = -30.0
    var successText: String
    let onFinish: () -> Void

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(.blue.withAlphaComponent(0.15)),
                    Color("#EED0FF")
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 24) {
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [.purple, .blue],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 120, height: 120)

                    Image(systemName: "checkmark")
                        .font(.system(size: 55, weight: .bold))
                        .foregroundStyle(.white)
                        .scaleEffect(scale)
                        .rotationEffect(.degrees(rotation))
                }
                Text("Success!")
                    .font(.largeTitle.bold())
                    .opacity(opacity)
                
                Text(successText)
                    .font(.body)
                    .foregroundStyle(.gray)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
                    .opacity(opacity)
            }
        }
        .onAppear {

            withAnimation(.spring(response: 0.6, dampingFraction: 0.6)) {
                scale = 1
                rotation = 0
            }

            withAnimation(.easeIn(duration: 0.6).delay(0.2)) {
                opacity = 1
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                dismiss()
            }
//            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
//                onFinish()
//            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                onFinish()
            }
        }
    }
}

#Preview {
    SuccessView(successText: "Success Message ", onFinish: {})
}
