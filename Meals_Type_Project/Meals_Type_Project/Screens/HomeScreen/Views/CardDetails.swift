//
//  CardDetails.swift
//  Meals_Type_Project
//
//  Created by Manisha Sinha on 19/06/26.
//

import Foundation
import SwiftUI

struct CategoryDetailView: View {
    let imageURL: String
    let description: String
    let categoryTypeName: String

    var body: some View {
        VStack{
            CustomAppBar(showleftBtn: true, title: categoryTypeName)
            ScrollView(showsIndicators: false) {
                VStack(alignment: .center) {
                    AsyncImage(url: URL(string: imageURL)) { phase in
                        switch phase {
                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFit()
                                .frame(width: 220, height: 220)
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                        case .failure:
                            Image(systemName: "photo")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 220, height: 220)
                                .background(Color.gray.opacity(0.15))
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                        case .empty:
                            ProgressView()
                                .frame(width: 220, height: 220)
                        @unknown default:
                            EmptyView()
                        }
                    }
                    .padding(.top)
                    
                }
                VStack(alignment: .leading, spacing: 20) {
                    Text(description)
                        .font(.body)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 20)
                    Spacer()
                    
                    Text("Price")
                        .font(.headline)
                        .foregroundColor(.black)
                        .multilineTextAlignment(.leading)
                        .padding(.horizontal, 20)
                }
                .frame(maxWidth: .infinity)
            }
        }
        .navigationBarHidden(true)
        .appGradientBackground()
        .appGradientBackground(AppGradient.diagonal)
        .safeAreaInset(edge: .bottom) {
            NavigationLink {
                PaymentPage()
            } label: {
                Text("Continue")
            }
            .fontWeight(.bold)
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 10)
            .padding()
            .background(LinearGradient(colors: [.purple, .blue], startPoint: .leading, endPoint: .trailing))
            .cornerRadius(12)
            .shadow(color: .black.opacity(0.25),
                    radius: 8,
                    x: 4,
                    y: 4)
            .padding(.horizontal, 20)
            .padding(.bottom, -20)
            .padding(.top, 20)
            .padding(.vertical, 20)
        }
    }
}

#Preview {
    CategoryDetailView(imageURL: "", description: "Chicken is a type of domesticated fowl, a subspecies of the red junglefowl. It is one of the most common and widespread domestic animals, with a total population of more than 19 billion as of 2011.[1] Humans commonly keep chickens as a source of food (consuming both their meat and eggs) and, more rarely, as pets.", categoryTypeName: "Chicken")
}
