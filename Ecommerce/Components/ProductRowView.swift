//
//  ProductRowView.swift
//  Ecommerce
//
//  Created by Manyuchi, Carrington C on 2025/12/30.
//

import SwiftUI

struct ProductRowView: View {
    @Environment(FavoritesManager.self) var favoritesManager: FavoritesManager
    let product: Product
    
    var body: some View {
        
        NavigationLink {
            ProductDetailView(product: product)
        } label: {

        VStack(alignment: .leading, spacing: 5) {
            Image(product.image)
                .resizable()
                .scaledToFill()
                .frame(width: 180, height: 150)
                .clipShape(UnevenRoundedRectangle(
                    cornerRadii: .init(topLeading: 15,
                                       bottomLeading: 0,
                                       bottomTrailing: 0,
                                       topTrailing: 15)))
            Group {
                
                Text("\(product.title)")
                    .lineLimit(1)
                    .font(.system(size: 15, weight: .semibold))
                
                Text(product.displayPrice)
                    .font(.system(size: 15))
                
                HStack {
                    Image(systemName: "star.fill")
                        .foregroundStyle(.yellow)
                        .font(.system(size: 14))
                    
                    Text("\(product.displayRating)")
                        .font(.system(size: 14))
                }
            }
            .foregroundStyle(.black)
            .padding(.horizontal, 5)
            Spacer()
        }
        .frame(width: 180, height: 270)
        .overlay(alignment: .topTrailing, content: {
            Button {
                //MARK: - Favorites - likes
                if favoritesManager.products.contains(product) {
                    favoritesManager.products.removeAll { $0.id == product.id }
                } else {
                    favoritesManager.products.append(product)
                }
            } label: {
                Image(systemName: favoritesManager.products.contains(product) ? "heart.fill" : "heart")
                    .foregroundStyle(.black)
            }
            .padding(8)
            
        })
        .overlay {
            RoundedRectangle(cornerRadius: 15)
                .stroke(Color(uiColor: UIColor.lightGray).opacity(0.4), lineWidth: 1)
        }
        }
    }
}

#Preview {
    NavigationStack {
        ProductRowView(product: ProductsClient.fetchProducts().first!)
            .environment(FavoritesManager())
    }
}
