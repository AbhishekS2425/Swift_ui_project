//
//  CustomAppBar.swift
//  Meals_Type_Project
//
//  Created by Manisha Sinha on 21/07/26.
//

import Foundation
import SwiftUI

struct CustomAppBar: View {
    var showleftBtn: Bool = false
    let title: String
    var showTralingBtn: Bool = false
    var appBarTralingButton: (() -> Void)? = nil
    var onBack: (() -> Void)? = nil
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack {
            HStack(spacing: 16) {
                if showleftBtn == true {
                    Button(action: {
                        if let onBack {
                            onBack()
                        } else {
                            dismiss()
                        }
                    }) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.black)
                            .frame(width: 40, height: 40)
                            .background(Color.black.opacity(0.08))
                            .clipShape(Circle())
                    }
                }
                Text(title)
                    .font(.system(size: 22, weight: .bold))
                    .foregroundColor(.black)
                
                Spacer()
                if showTralingBtn == true {
                    Button(action: {
                        if let appBarTralingButton {
                            appBarTralingButton()
                        } else {
                            dismiss()
                        }
                    }) {
                        Image(systemName: "person.crop.circle.fill")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.black)
                            .frame(width: 40, height: 40)
                            .background(Color.black.opacity(0.08))
                            .clipShape(Circle())
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            Divider()
        }
        //.background(Color.white)
    }
}

#Preview {
    CustomAppBar(title: "Profile", showTralingBtn: false, onBack: {})
}
