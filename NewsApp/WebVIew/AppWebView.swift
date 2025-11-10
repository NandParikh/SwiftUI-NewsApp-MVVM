//
//  AppWebView.swift
//  NewsApp
//
//  Created by                     Nand Parikh on 10/11/25.
//

import Foundation
import WebKit
import SwiftUI

struct AppWebView: UIViewRepresentable {
    let urlString: String

    func makeUIView(context: Context) -> WKWebView {
        WKWebView()
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {
        guard let url = URL(string: urlString) else { return }
        let request = URLRequest(url: url)
        uiView.load(request)
    }
}
