//
//  NewsViewModel.swift
//  NewsApp
//
//  Created by                     Nand Parikh on 10/11/25.
//

import Foundation

@MainActor
@Observable
class NewsViewModel {
    var newsModel : NewsModel = NewsModel(data: [])    
    var isLoading = false
    var errormessage : String?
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


