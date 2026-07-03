//
//  LoginViewModel.swift
//  Meals_Type_Project
//
//  Created by Manisha Sinha on 28/06/26.
//

import Foundation
import SwiftUI
import Combine

class LoginViewModel: ObservableObject {

    @Published var email = ""
    @Published var password = ""
    @Published var isLoggedIn = UserDefaults.standard.bool(forKey: "isLoggedIn")
    @Published var errorMessage = ""
    @Published var showAlert = false
    @Published var showLogoutAlert: Bool = false
    @Published var navigateToForgotScreen: Bool = false
    @Published var resetPassword = ""
    @Published var showSuccess = false
    @Published var setEmail = ""
    @Published var setPassword = ""

    private var validEmail = "abhi.share@gmail.com"
    private var validPassword = "123456789@"
    private let passwordKey = "savedPassword"
    private let emailKey = "savedEmail"

    init() {
        validEmail = UserDefaults.standard.string(forKey: emailKey) ?? "abhi.share@gmail.com"
        validPassword = UserDefaults.standard.string(forKey: passwordKey) ?? "123456789@"
    }
    
    func login() {
        guard !email.isEmpty else {
            showError("Please enter email.")
            return
        }
        guard !password.isEmpty else {
            showError("Please enter password.")
            return
        }
        if email == validEmail && password == validPassword {
            UserDefaults.standard.set(true, forKey: "isLoggedIn")
            isLoggedIn = true
        } else {
            showError("Invalid email or password.")
        }
    }

    func logout() {
        UserDefaults.standard.set(false, forKey: "isLoggedIn")
        isLoggedIn = false
    }
    
    func signUp() {
        guard !setEmail.isEmpty else {
            showError("Please enter email.")
            return
        }
        guard isValidEmail(setEmail) else {
            showError("Please enter a valid email.")
            return
        }
        guard !setPassword.isEmpty else {
            showError("Please enter password.")
            return
        }
        guard setPassword.count >= 8 else {
            showError("Password must be at least 8 characters.")
            return
        }
        validEmail = setEmail
        validPassword = setPassword
        UserDefaults.standard.set(validEmail, forKey: emailKey)
        UserDefaults.standard.set(validPassword, forKey: passwordKey)
        email = setEmail
        password = setPassword
        setEmail = ""
        setPassword = ""
        showSuccess = true
    }
    
    func forgotPassword() {
        guard !resetPassword.isEmpty else {
            showError("Please enter a new password.")
            return
        }
        guard resetPassword.count >= 8 else {
            showError("Password must be at least 8 characters.")
            return
        }
        validPassword = resetPassword
        UserDefaults.standard.set(validPassword, forKey: passwordKey)
        password = ""
        resetPassword = ""
        showSuccess = true
    }
    
    private func isValidEmail(_ email: String) -> Bool {
        let emailRegex = "^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"
        return NSPredicate(format: "SELF MATCHES %@", emailRegex)
            .evaluate(with: email)
    }

    private func showError(_ message: String) {
        errorMessage = message
        showAlert = true
    }
}
