//
//  ContentView.swift
//  Meals_Type_Project
//
//  Created by Manisha Sinha on 19/06/26.
//

import SwiftUI

struct MealsHomeView: View {
    @EnvironmentObject var loginVM: LoginViewModel
    @StateObject var mealsViewModel: MealsViewModel = MealsViewModel()
    @State private var isSearching = false
    @State private var searchText = ""
    
    var filteredCategories: [MealsItemModel] {
        if searchText.isEmpty {
            return mealsViewModel.mealCategories
        }
        return mealsViewModel.mealCategories.filter {
            $0.category.localizedCaseInsensitiveContains(searchText) ||
            $0.categoryDescription.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 12) {
                    if mealsViewModel.isLoading {
                        ForEach(0..<8, id: \.self) { _ in
                            CategoryCardShimmerView()
                        }
                    } else if filteredCategories.isEmpty {
                        VStack(spacing: 12) {
                            Image(systemName: "fork.knife.circle")
                                .font(.system(size: 52))
                                .foregroundColor(.gray.opacity(0.5))
                            Text("No results for \"\(searchText)\"")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.top, 80)
                    } else {
                        ForEach(filteredCategories, id: \.idCategory) { meal in
                            // let meal = mealsViewModel.mealCateogrie[index]
                            NavigationLink(destination: CategoryDetailView(
                                imageURL: meal.categoryThumb,
                                description: meal.categoryDescription,
                                categoryTypeName: meal.category
                            )) {
                                CategoryCardView(meal: meal)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 20)
                .padding(.bottom, 20)
            }
//            .background(LinearGradient(
//                colors: [
//                    Color(.blue.withAlphaComponent(0.15)),
//                    Color("#EED0FF")
//                ],
//                startPoint: .topLeading,
//                endPoint: .bottomTrailing
//            ))
            .appGradientBackground()
            .appGradientBackground(AppGradient.diagonal)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Logout") {
                        loginVM.showLogoutAlert = true
                    }
                }
            }
            .navigationTitle("Meal Categories")
            .refreshable {
                Task {
                    await mealsViewModel.fetchCategories()
                }
            }
            .commonAlert(isPresented: $loginVM.showLogoutAlert,
                         title: "Logout",
                         message: "Are you sure you want to logout?",
                         buttonTitle: "Logout", action: {
                loginVM.logout()
            })
            .commonAlert(isPresented: $mealsViewModel.showErrorAlert,
                         title: "Error",
                         message: mealsViewModel.errorMessage ?? "An unknown error occurred.",
                         buttonTitle: "Retry", action: {
                Task {
                    await mealsViewModel.fetchCategories()
                }
            })
        }
        .onAppear {
            Task{
                await mealsViewModel.fetchCategories()
            }
        }
    }
}

struct CategoryCardView: View {
    let meal: MealsItemModel

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 6) {
                Text(meal.category)
                    .font(.headline)
                    .foregroundColor(.primary)
                    .lineLimit(1)
                Text(meal.categoryDescription)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
            }
            Spacer()
            AsyncImage(url: URL(string: meal.categoryThumb)) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(width: 70, height: 70)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                case .failure:
                    Image(systemName: "photo")
                        .frame(width: 70, height: 70)
                        .background(Color.gray.opacity(0.2))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                case .empty:
                    ProgressView()
                        .frame(width: 70, height: 70)
                @unknown default:
                    EmptyView()
                }
            }
        }
        .padding(16)
        .background(Color(.systemBackground))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(LinearGradient(colors: [.purple, .blue], startPoint: .leading, endPoint: .trailing), lineWidth: 1)//appGradientBackground()
        )
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
    }
}

#Preview {
    MealsHomeView().environmentObject(LoginViewModel())
}



//            .navigationBarTitleDisplayMode(.large)
//            .toolbar {
//                ToolbarItem(placement: .navigationBarTrailing) {
//                    Button {
//                        withAnimation(.easeInOut(duration: 0.25)) {
//                            isSearching.toggle()
//                            if !isSearching { searchText = "" }
//                        }
//                    } label: {
//                        Image(systemName: isSearching ? "xmark" : "magnifyingglass")
//                    }
//                }
//            }




//            VStack(alignment: .leading) {
//                if isSearching {
//                    HStack(spacing: 5) {
//                        Image(systemName: "magnifyingglass")
//                            .foregroundColor(.gray)
//
//                        TextField("Search categories...", text: $searchText)
//                            .autocorrectionDisabled()
//                            .textInputAutocapitalization(.never)
//
//                        if !searchText.isEmpty {
//                            Button {
//                                searchText = ""
//                            } label: {
//                                Image(systemName: "xmark.circle.fill")
//                                    .foregroundColor(.gray)
//                            }
//                        }
//
//                        Button("Cancel") {
//                            searchText = ""
//                            isSearching = false
//                            UIApplication.shared.sendAction(
//                                #selector(UIResponder.resignFirstResponder),
//                                to: nil, from: nil, for: nil
//                            )
//                        }
//                        .foregroundColor(.accentColor)
//                    }
//                    .padding(.horizontal, 16)
//                    .padding(.vertical, 10)
//                    .background(Color(.systemBackground))
//                    .transition(.move(edge: .top).combined(with: .opacity))
//                    .overlay(RoundedRectangle(cornerRadius: 12)
//                        .stroke(Color.gray.opacity(0.25), lineWidth: 1)
//                    )
//                }
//            }
//            .padding(.horizontal, 16)
//            .padding(.top, 1)
