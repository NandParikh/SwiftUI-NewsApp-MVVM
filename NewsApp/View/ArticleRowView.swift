//
//  ArticleRowView.swift
//  NewsApp
//
//  Created by                     Nand Parikh on 10/11/25.
//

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
            description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.",
            url: "",
            imageURL: ""
        )
    )
}
