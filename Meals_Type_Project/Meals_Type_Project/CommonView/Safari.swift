//
//  Safari.swift
//  Meals_Type_Project
//
//  Created by Manisha Sinha on 28/06/26.
//

import Foundation
import SwiftUI
import SafariServices


extension View {
    func openSafari(url: String) {

        guard let url = URL(string: url) else { return }

        UIApplication.shared.open(url)
    }
}

struct SafariView: UIViewControllerRepresentable {

    let url: URL

    func makeUIViewController(context: Context) -> SFSafariViewController {
        SFSafariViewController(url: url)
    }

    func updateUIViewController(_ uiViewController: SFSafariViewController, context: Context) {}
}
