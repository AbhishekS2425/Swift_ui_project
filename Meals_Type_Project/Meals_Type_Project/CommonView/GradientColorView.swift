//
//  GradientColorView.swift
//  Meals_Type_Project
//
//  Created by Manisha Sinha on 28/06/26.
//

import SwiftUI
// MARK: - App Colors
extension Color {
    static let gradientTop    = Color(hex: "#FFF8F0") // Warm Cream
    static let gradientMiddle = Color(hex: "#F5E9EB") // Soft Blush
    static let gradientBottom = Color(hex: "#EBDAE6") // Dusty Rose

    // Convenience hex initializer
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r = Double((int >> 16) & 0xFF) / 255
        let g = Double((int >> 8)  & 0xFF) / 255
        let b = Double(int         & 0xFF) / 255
        self.init(red: r, green: g, blue: b)
    }
}

// MARK: - Gradient Definition
struct AppGradient {

    /// The standard 3-stop launch screen gradient (top → middle → bottom)
    static let launch = LinearGradient(
        stops: [
            .init(color: .gradientTop,    location: 0.0),
            .init(color: .gradientMiddle, location: 0.5),
            .init(color: .gradientBottom, location: 1.0)
        ],
        startPoint: .top,
        endPoint:   .bottom
    )

    /// Top half only — useful for headers / nav bars
    static let topHalf = LinearGradient(
        colors: [.gradientTop, .gradientMiddle],
        startPoint: .top,
        endPoint:   .bottom
    )

    /// Bottom half only — useful for tab bars / footers
    static let bottomHalf = LinearGradient(
        colors: [.gradientMiddle, .gradientBottom],
        startPoint: .top,
        endPoint:   .bottom
    )

    /// Diagonal variant — useful for cards
    static let diagonal = LinearGradient(
        colors: [.gradientTop, .gradientMiddle, .gradientBottom],
        startPoint: .topLeading,
        endPoint:   .bottomTrailing
    )

    /// Reversed — bottom to top
    static let reversed = LinearGradient(
        colors: [.gradientBottom, .gradientMiddle, .gradientTop],
        startPoint: .top,
        endPoint:   .bottom
    )
}

// MARK: - View Modifier
struct AppGradientBackground: ViewModifier {
    var gradient: LinearGradient = AppGradient.launch

    func body(content: Content) -> some View {
        content
            .background(gradient.ignoresSafeArea())
    }
}

extension View {
    /// Apply the launch screen gradient as background
    func appGradientBackground(_ gradient: LinearGradient = AppGradient.launch) -> some View {
        self.modifier(AppGradientBackground(gradient: gradient))
    }
}

// MARK: - Reusable Background View
struct GradientBackgroundView: View {
    var gradient: LinearGradient = AppGradient.launch

    var body: some View {
        gradient
            .ignoresSafeArea()
    }
}

// MARK: - Preview
#Preview {
    ZStack {
        GradientBackgroundView()

        VStack(spacing: 20) {
            Text("Meal Categories")
                .font(.largeTitle.bold())
                .foregroundColor(.primary)

            Text("Login Screen Preview")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
    }
}
