//
//  NewsHeadlinesView.swift
//  NewsApp
//
//  Created by                     Nand Parikh on 10/11/25.
//

import SwiftUI
import WebKit

struct NewsHeadlinesView: View {
    @State private var vm = NewsViewModel()
    
    var body: some View {
        NavigationStack{
            ZStack{
                BackgroundView()
                
                List{
                    ForEach(vm.newsModel.data) { newsModel in
                        NavigationLink {
                            AppWebView(urlString: newsModel.url)
                            //In iOS 26
                            //WebView(url: URL(string: newsModel.url))
                        } label: {
                            ArticleRowView(datum: newsModel)
                        }
                        
                    }
                }
                
                if vm.isLoading{
                    ProgressView("Loading...")
                        .font(.headline)
                        .padding()
                        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
                        .shadow(radius: 10)
                }
            }
            .alert("Error", isPresented: .constant(vm.errormessage != nil)) {
                Button("OK"){
                    vm.errormessage = nil
                }
            } message: {
                Text(vm.errormessage ?? "")
            }
            .navigationTitle("Top Headlines")
            .refreshable {
                await vm.fetchHeadlines()
            }
            
        }
        
    }
}

#Preview {
    NewsHeadlinesView()
}

struct BackgroundView : View {
    var body: some View {
        LinearGradient(
            colors: [.blue.opacity(0.2), .purple.opacity(0.3)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        ).blur(radius: 40)
        .ignoresSafeArea()
    }
}
