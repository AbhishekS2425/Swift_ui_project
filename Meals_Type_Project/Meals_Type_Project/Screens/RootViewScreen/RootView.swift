//
//  RootView.swift
//  Meals_Type_Project
//
//  Created by Manisha Sinha on 28/06/26.
//

import SwiftUI

struct RootView: View {
    @StateObject private var loginVM = LoginViewModel()
    var body: some View {
        Group {
            if loginVM.isLoggedIn {
                MealsHomeView()
            } else {
                LoginView()
            }
        }
        .environmentObject(loginVM)
    }
}

#Preview {
    RootView()
}
