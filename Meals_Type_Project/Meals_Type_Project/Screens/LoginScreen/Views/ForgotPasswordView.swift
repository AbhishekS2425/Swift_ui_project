//
//  ForgotPasswordView.swift
//  Meals_Type_Project
//
//  Created by Manisha Sinha on 28/06/26.
//

import SwiftUI

struct ForgotPasswordView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var viewModel: LoginViewModel
    @State private var isSecure = true
    @State private var rememberMe = false
    
    var body: some View {
        NavigationStack {
            GeometryReader { geometry in
                let width = geometry.size.width
                let height = geometry.size.height
                let isTablet = width > 600
                let horizontalPadding = isTablet ? width * 0.15 : width * 0.08
                let logoSize = isTablet ? width * 0.12 : width * 0.22
                let titleSize = isTablet ? width * 0.04 : width * 0.085
                let buttonHeight = isTablet ? 60.0 : 56.0
                let textFieldHeight = isTablet ? 60.0 : 55.0
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: height * 0.03) {
                        Spacer(minLength: height * 0.04)
                        ZStack {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        colors: [.purple, .blue],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                            Image(systemName: "lock.shield.fill")
                                .foregroundColor(.white)
                                .font(.system(size: logoSize * 0.45))
                        }
                        .frame(width: logoSize,
                               height: logoSize)
                        VStack(spacing: 8) {
                            
                            Text("Forgot Password")
                                .font(.system(size: titleSize,
                                              weight: .bold))
                            
                            Text("Please enter the password associated with your account and we'll set the new password")
                                .foregroundColor(.gray)
                                .multilineTextAlignment(.center)
                                .lineSpacing(4)
                        }
                        VStack(spacing: 18) {
                            HStack {
                                if isSecure {
                                    SecureField("New Password",
                                                text: $viewModel.resetPassword)
                                } else {
                                    TextField("New Password",
                                              text: $viewModel.resetPassword)
                                }
                                Button {
                                    isSecure.toggle()
                                } label: {
                                    Image(systemName:
                                            isSecure
                                          ? "eye.slash"
                                          : "eye")
                                }
                            }
                            .padding()
                            .frame(height: textFieldHeight)
                            .background(Color(.systemGray6))
                            .cornerRadius(16)
                            .cardStyle()
                            Button {
                                viewModel.forgotPassword()
                            } label: {
                                Text("Set Password")
                                    .font(.headline)
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .frame(height: buttonHeight)
                                    .background(
                                        LinearGradient(
                                            colors: [.purple, .blue],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                    .cornerRadius(18)
                            }
                        }
                        Spacer(minLength: 400)
                    }
                    .padding(.horizontal, horizontalPadding)
                    .frame(minHeight: height)
                }
//                .background(LinearGradient(
//                    colors: [
//                        Color(.blue.withAlphaComponent(0.15)),
//                        Color("#EED0FF")
//                    ],
//                    startPoint: .topLeading,
//                    endPoint: .bottomTrailing
//                ))
                .appGradientBackground()
                .appGradientBackground(AppGradient.diagonal)
                .commonAlert(isPresented: $viewModel.showAlert, title: "Forgot Password Failed", message: viewModel.errorMessage, buttonTitle: "Ok", action: {})
            }
        }
        .navigationDestination(isPresented: $viewModel.showSuccess) {
            SuccessView(successText: "Your password has been updated successfully.") {
                dismiss()
            }
        }
    }
}

#Preview {
    ForgotPasswordView().environmentObject(LoginViewModel())
}
