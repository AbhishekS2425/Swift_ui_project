//
//  AlertView.swift
//  Meals_Type_Project
//
//  Created by Manisha Sinha on 28/06/26.
//

import Foundation
import SwiftUI

struct CommonAlertModifier: ViewModifier {

    @Binding var isPresented: Bool

    let title: String
    let message: String
    let buttonTitle: String
    let action: () -> Void

    func body(content: Content) -> some View {
        content.alert(title, isPresented: $isPresented) {

            Button(buttonTitle, role: .destructive) {
                action()
            }

            Button("Cancel", role: .cancel) { }

        } message: {
            Text(message)
        }
    }
}

extension View {

    func commonAlert(
        isPresented: Binding<Bool>,
        title: String,
        message: String,
        buttonTitle: String,
        action: @escaping () -> Void
    ) -> some View {

        modifier(
            CommonAlertModifier(
                isPresented: isPresented,
                title: title,
                message: message,
                buttonTitle: buttonTitle,
                action: action
            )
        )
    }
}
