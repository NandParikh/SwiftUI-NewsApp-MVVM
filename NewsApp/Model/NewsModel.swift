//
//  NewsModel.swift
//  NewsApp
//
//  Created by                     Nand Parikh on 10/11/25.
//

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
 
