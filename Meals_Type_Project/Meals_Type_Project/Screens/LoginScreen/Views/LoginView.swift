//
//  LoginView.swift
//  Meals_Type_Project
//
//  Created by Manisha Sinha on 27/06/26.
//

import SwiftUI

struct LoginView: View {
    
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
                            Text("Welcome Back")
                                .font(.system(size: titleSize,
                                              weight: .bold))
                            
                            Text("Sign in to continue")
                                .foregroundColor(.gray)
                        }
                        
                        VStack(spacing: 18) {
                            
                            TextField("Email", text: $viewModel.email)
                                .padding()
                                .frame(height: textFieldHeight)
                                .background(Color(.systemGray6))
                                .cornerRadius(16)
                                .textInputAutocapitalization(.never)
                                .cardStyle()
                            
                            HStack {
                                if isSecure {
                                    SecureField("Password",
                                                text: $viewModel.password)
                                } else {
                                    TextField("Password",
                                              text: $viewModel.password)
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
                        }
                        HStack {
                            Toggle("", isOn: $rememberMe)
                                .labelsHidden()
                            Text("Remember Me")
                                .font(.subheadline)
                            
                            Spacer()
                            //                            Button("Forgot Password") {
                            //                                viewModel.navigateToForgotScreen = true
                            //                            }
                            NavigationLink {
                                ForgotPasswordView()
                            } label: {
                                Text("Forgot Password")
                            }
                            .foregroundColor(.purple)
                        }
                        //                        .navigationDestination(isPresented: $viewModel.navigateToForgotScreen) {
                        //                            HomeView()
                        //                        }
                        
                        Button {
                            viewModel.login()
                        } label: {
                            
                            Text("Login")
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
                        HStack {
                            Rectangle()
                                .fill(Color.gray.opacity(0.3))
                                .frame(height: 1)
                            Text("OR")
                                .foregroundColor(.gray)
                            Rectangle()
                                .fill(Color.gray.opacity(0.3))
                                .frame(height: 1)
                        }
                        VStack(spacing: 15) {
                            socialButton(
                                title: "Continue with Google",
                                image: "globe",
                                url: "https://accounts.google.com"
                            )
                            socialButton(
                                title: "Continue with Apple",
                                image: "apple.logo",
                                url: "https://appleid.apple.com"
                            )
                        }
                        
                        HStack {
                            Text("Don't have an account?")
                            NavigationLink {
                                SignUpView()
                            } label: {
                                Text("Sign Up")
                            }
                            .foregroundColor(.purple)
                        }
                        Spacer(minLength: 30)
                    }
                    .padding(.horizontal, horizontalPadding)
                    .frame(minHeight: height)
                }
                .commonAlert(isPresented: $viewModel.showAlert, title: "Login Failed", message: viewModel.errorMessage, buttonTitle: "Ok", action: {})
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
            }
        }
    }
    
    @ViewBuilder
    func socialButton(
        title: String,
        image: String,
        url: String
    ) -> some View {
        
        NavigationLink {
            SafariView(url: URL(string: url)!)
        } label: {
            HStack {
                Image(systemName: image)
                
                Text(title)
                    .fontWeight(.medium)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background(Color(.systemGray6))
            .cornerRadius(16)
        }
        .buttonStyle(.plain)
        .cardStyle()
    }
}

#Preview {
    LoginView().environmentObject(LoginViewModel())
}
