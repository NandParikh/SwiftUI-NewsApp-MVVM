
https://github.com/user-attachments/assets/59d945e2-675f-4e04-98ce-333ced7a115a

# 🗞️ SwiftUI News App (MVVM Architecture)

---

## 📘 Overview

This SwiftUI application demonstrates the **MVVM (Model-View-ViewModel)** architecture using a **News App** example.  
It fetches live news headlines from an API, displays them in a list, and allows navigation to detailed web pages using SwiftUI's `NavigationStack`.

---

## 📂 Folder Structure

**NewsApp**
NewsAppApp.swift

**Model**
   NewsModel.swift

**View**
  NewsHeadlinesView.swift,
  ArticleRowView.swift

**ViewModel**
  NewsViewModel.swift
  
**WebView**
AppWebView.swift

---
Entry Point
---
```swift
import SwiftUI

@main
struct NewsAppApp: App {
    var body: some Scene {
        WindowGroup {
            NewsHeadlinesView()
        }
    }
}
```

---
Model - NewsModel
---
```swift

import Foundation

// MARK: - NewsModel
struct NewsModel: Codable {
    let data: [Datum]
}

// MARK: - Datum
struct Datum: Codable, Identifiable {
    var id = UUID()
    let title, description : String
    let url: String
    let imageURL: String
    
    enum CodingKeys: String, CodingKey {
        case title, description,url
        case imageURL = "image_url"        
    }
}
```

---
ViewModel - NewsViewModel
---
```swift

import Foundation

@MainActor
@Observable
class NewsViewModel {
    var newsModel : NewsModel = NewsModel(data: [])    
    var isLoading = false
    var errormessage : String?
     private let apiKey = "YOUR_API_KEY"
    private let apiKey = ""
    
    init() {
        Task{
            await fetchHeadlines()
        }
    }
    
    
    func fetchHeadlines() async {
        
        isLoading = true
        errormessage = nil
        
        let urlString = "https://api.thenewsapi.com/v1/news/all?api_token=\(apiKey)&search=usd"
        
        guard let url = URL(string: urlString) else {
            errormessage = "Invalid URL"
            isLoading = false
            return
        }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let decoded = try JSONDecoder().decode(NewsModel.self, from: data)
            newsModel = decoded
            
        } catch  {
            errormessage = "Failed to load news \(error.localizedDescription)"
        }
        
        isLoading = false
    }
}
```

---
View
---

---
ArticleRowView
---
```swift
import SwiftUI

struct ArticleRowView: View {
    let datum : Datum
    
    var body: some View {
        HStack(alignment: .top){
            AsyncImage(url: URL(string: datum.imageURL)) { phase in
                
                switch phase {
                case .empty:
                    RoundedRectangle(cornerRadius: 10)
                        .fill(.thinMaterial)
                        .frame(width: 80, height: 80)
                        .overlay {
                            ProgressView()
                        }
                    
                case .success(let image):
                    image.resizable()
                        .scaledToFill()
                        .frame(width: 80, height: 80)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    
                case .failure(let error):
                    RoundedRectangle(cornerRadius: 10)
                        .fill(.thinMaterial)
                        .frame(width: 80, height: 80)
                        .overlay {
                            Image(systemName: "photo")
                                .foregroundStyle(.secondary)
                        }
                @unknown default:
                    EmptyView()
                }
                
            }
            
            VStack(alignment: .leading) {
                Text(datum.title)
                    .font(.headline)
                    .foregroundStyle(.primary)
                
                Text(datum.description)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }
        }
        
    }
}

#Preview {
    ArticleRowView(
        datum: Datum(
            title: "Some Title",
            description: "Lorem ipsum dolor sit amet",
            url: "",
            imageURL: ""
        )
    )
}

```

---
NewsHeadlinesView
---
```swift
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

```
---
WebView
---
```swift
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
```

