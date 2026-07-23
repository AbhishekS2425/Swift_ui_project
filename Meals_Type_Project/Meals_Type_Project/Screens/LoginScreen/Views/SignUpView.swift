//
//  SignUpView.swift
//  Meals_Type_Project
//
//  Created by Manisha Sinha on 28/06/26.
//

import SwiftUI

struct SignUpView: View {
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
                    VStack (spacing: height * 0.03){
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
                            Text("Sign Up")
                                .font(.system(size: titleSize,
                                              weight: .bold))
                            Text("Join us today! Enter your email and password to create your account.")
                                .foregroundColor(.gray)
                                .multilineTextAlignment(.center)
                                .lineSpacing(4)
                        }
                        VStack(spacing: 18) {
                            TextField("Name",text: $viewModel.setUserName)
                                .padding()
                                .frame(height: textFieldHeight)
                                .background(Color(.systemGray6))
                                .cornerRadius(16)
                                .cardStyle()
                            TextField("Email",text: $viewModel.setEmail)
                            .padding()
                            .frame(height: textFieldHeight)
                            .background(Color(.systemGray6))
                            .cornerRadius(16)
                            .cardStyle()
                            HStack {
                                if isSecure {
                                    SecureField("Password",
                                                text: $viewModel.setPassword)
                                } else {
                                    TextField("Password",
                                              text: $viewModel.setPassword)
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
                                viewModel.signUp()
                            } label: {
                                Text("Sign Up")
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
                        .padding(.horizontal, horizontalPadding)
                    }
                }
                .commonAlert(isPresented: $viewModel.showAlert, title: "Sign Up Failed", message: viewModel.errorMessage, buttonTitle: "Ok", action: {})
                .appGradientBackground()
                .appGradientBackground(AppGradient.diagonal)
            }
        }
        .navigationDestination(isPresented: $viewModel.showSuccess) {
            SuccessView(successText: "Your account has been created successfully.") {
                dismiss()
            }
        }
    }
}

#Preview {
    SignUpView().environmentObject(LoginViewModel())
}
