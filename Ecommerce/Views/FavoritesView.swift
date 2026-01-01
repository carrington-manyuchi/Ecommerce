//
//  FavoritesView.swift
//  Ecommerce
//
//  Created by Manyuchi, Carrington C on 2025/12/31.
//

import SwiftUI

struct FavoritesView: View {
    @State var viewModel = FavoritesViewModel()
    
    fileprivate func favoriteProductRow(product: Product) -> some View {
        HStack {
            Image(product.image)
                .resizable()
                .scaledToFit()
                .frame(width: 70, height: 70)
            
            VStack(alignment: .leading) {
                Text(product.title)
                    .font(.system(size: 15, weight: .semibold))
                    .padding(.bottom, 1)
                
                Text(product.description)
                    .font(.system(size: 15))
                    .lineLimit(2)
            }
            
            Button {
                //MARK: - TODO
            } label: {
                Image(systemName: "heart.fill")
                    .font(.system(size: 15))
            }
        }
    }
    
    var body: some View {
        VStack {
            List(viewModel.products) { product in
                favoriteProductRow(product: product)
            }
        }
        .overlay {
            if viewModel.products.isEmpty {
                Text("Nothing to see here...")
            }
           
        }
    }
}

#Preview {
    FavoritesView()
}
