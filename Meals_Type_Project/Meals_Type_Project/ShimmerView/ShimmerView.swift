//
//  ShimmerView.swift
//  Meals_Type_Project
//
//  Created by Manisha Sinha on 19/06/26.
//

import Foundation
import SwiftUI

struct ShimmerView: View {
    @State private var isAnimating = false

    var body: some View {
        LinearGradient(
            colors: [
                Color.gray.opacity(0.2),
                Color.gray.opacity(0.4),
                Color.gray.opacity(0.2)
            ],
            startPoint: isAnimating ? .leading : .trailing,
            endPoint: isAnimating ? .trailing : .leading
        )
        .onAppear {
            withAnimation(
                .linear(duration: 1.2)
                .repeatForever(autoreverses: false)
            ) {
                isAnimating = true
            }
        }
    }
}

struct CategoryCardShimmerView: View {
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 8) {

                // Title placeholder
                ShimmerView()
                    .frame(width: 120, height: 14)
                    .clipShape(RoundedRectangle(cornerRadius: 6))

                // Description placeholder lines
                ShimmerView()
                    .frame(maxWidth: .infinity)
                    .frame(height: 12)
                    .clipShape(RoundedRectangle(cornerRadius: 6))

                ShimmerView()
                    .frame(width: 180, height: 12)
                    .clipShape(RoundedRectangle(cornerRadius: 6))
            }

            Spacer()

            // Image placeholder
            ShimmerView()
                .frame(width: 70, height: 70)
                .clipShape(RoundedRectangle(cornerRadius: 10))
        }
        .padding(16)
        .background(Color(.systemBackground))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.gray.opacity(0.25), lineWidth: 1)
        )
        .cornerRadius(12)
    }
}
