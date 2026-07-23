//
//  ProfileView.swift
//  Meals_Type_Project
//
//  Created by Manisha Sinha on 21/07/26.
//

import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var loginVM: LoginViewModel
    @StateObject private var profileViewModel: ProfileViewModel = ProfileViewModel()
    
    var body: some View {
        NavigationStack {
            VStack{
                CustomAppBar(showleftBtn: true, title: "Profile", showTralingBtn: false)
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 16) {
                        ProfileNameCardView(icon: "person.crop.circle", title: "Nitesh Singh", mobileNo: "+918762340123") {
                            profileViewModel.showEditProfile = true
                        }
                        Text("Manage")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.primary)
                        SettingsCard {
                            ManageRow(icon: "square.and.pencil", title: "Your reviews") {
                                // action
                            }
                            Divider().padding(.leading, 20)
                                     .padding(.trailing, 20)
                            
                            ManageRow(icon: "bookmark", title: "Hotlists") {
                                // action
                            }
                            Divider().padding(.leading, 20)
                                     .padding(.trailing, 20)
                            
                            ManageRow(icon: "figure.walk", title: "Been here") {
                                // action
                            }
                            Divider().padding(.leading, 20)
                                     .padding(.trailing, 20)
                            
                            ManageRow(icon: "flame", title: "My Hype list") {
                                // action
                            }
                            Divider().padding(.leading, 20)
                                     .padding(.trailing, 20)
                            
                            ManageRow(icon: "creditcard", title: "Payment settings") {
                                // action
                            }
                            Divider().padding(.leading, 20)
                                     .padding(.trailing, 20)
                            
                            ManageRow(icon: "paintpalette", title: "Appearance", trailingText: "Light") {
                                // action
                            }
                        }
                        Text("Support")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.primary)
                        SettingsCard {
                            ManageRow(icon: "questionmark.circle", title: "Frequently asked questions") {
                                // action
                            }
                            Divider().padding(.leading, 20)
                                     .padding(.trailing, 20)
                            ManageRow(icon: "bubble.left.and.bubble.right", title: "Chat with us") {
                                // action
                            }
                            Divider().padding(.leading, 20)
                                     .padding(.trailing, 20)
                            ManageRow(icon: "square.and.arrow.up", title: "Share feedback") {
                            }
                        }
                        Text("More")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.primary)
                        SettingsCard {
                            ManageRow(icon: "gearshape", title: "Account Settings") {
                                // action
                            }
                            Divider().padding(.leading, 20)
                                     .padding(.trailing, 20)
                            ManageRow(icon: "info.circle", title: "About us") {
                                // action
                            }
                            Divider().padding(.leading, 20)
                                     .padding(.trailing, 20)
                            ManageRow(icon: "rectangle.portrait.and.arrow.right", title: "Logout") {
                                loginVM.showLogoutAlert = true
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top)
                    .padding(.bottom)
                }
            }
            .navigationBarHidden(true)
            .commonAlert(isPresented: $loginVM.showLogoutAlert,
                         title: "Logout",
                         message: "Are you sure you want to logout?",
                         buttonTitle: "Logout", action: {
                loginVM.logout()
            })
            .appGradientBackground()
            .appGradientBackground(AppGradient.diagonal)
        }
        .navigationDestination(isPresented: $profileViewModel.showEditProfile) {
            ProfileEditView()
        }
    }
}

struct ProfileNameCardView: View {
    let icon: String
    let title: String?
    let mobileNo: String
    var action: () -> Void
    
    var body: some View {
        Button(action: action){
            VStack(spacing: 10) {
                HStack(spacing: 8) {
                    Image(systemName: icon)
                        .font(.system(size: 50, weight: .regular))
                        .foregroundColor(.primary)
                       // .frame(width: 24, height: 24)

                    VStack(alignment: .leading, spacing: 4){
                        Text(title ?? "Ajay")
                            .font(.body.weight(.semibold))
                            .foregroundColor(.primary)
                        Text(mobileNo)
                            .font(.system(size: 14, weight: .regular))
                            .foregroundColor(.primary)
                    }
                    Spacer()
                }
                Divider().padding(.leading, 4)
                         .padding(.trailing, 4)
                Text("Complete your profile. so we can surprise you on your special days!")
                    .font(.system(size: 14, weight: .regular))
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.leading)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .cardStyle()
        }
    }
}

struct ManageRow: View {
    let icon: String
    let title: String
    var trailingText: String? = nil
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                Image(systemName: icon)
                    .font(.system(size: 18, weight: .regular))
                    .foregroundColor(.primary)
                    .frame(width: 24, height: 24)

                Text(title)
                    .font(.headline)
                  // .font(.body.weight(.semibold))
                    .foregroundColor(.primary)

                Spacer()

                if let trailingText {
                    Text(trailingText)
                        .font(.body)
                        .foregroundColor(.secondary)
                }

                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.secondary)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

struct SettingsCard<Content: View>: View {
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            content
        }
        .cardStyle()
    }
}

#Preview {
    ProfileView().environmentObject(LoginViewModel())
}

