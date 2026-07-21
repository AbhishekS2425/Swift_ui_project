//
//  ProfileEditView.swift
//  Meals_Type_Project
//
//  Created by Manisha Sinha on 21/07/26.
//

import SwiftUI

struct ProfileEditView: View {
    var body: some View {
        NavigationStack {
            VStack {
                CustomAppBar(showleftBtn: true,title: "Edit Profile")
                Spacer()
            }
            .appGradientBackground()
            .appGradientBackground(AppGradient.diagonal)
        }
        .navigationBarHidden(true)
    }
}

#Preview {
    ProfileEditView()
}
