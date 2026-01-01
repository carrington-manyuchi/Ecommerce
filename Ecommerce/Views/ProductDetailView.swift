//
//  ProductDetailView.swift
//  Ecommerce
//
//  Created by Manyuchi, Carrington C on 2025/12/31.
//

import SwiftUI

struct ProductDetailView: View {
    
    let product: Product
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 10) {
                Image(product.image)
                    .bannerImageStyle()
                
                Group {
                    Text(product.title)
                        .aligned(.leading)
                        .font(.system(size: 20, weight: .semibold))
                    
                    Text(product.description)
                        .font(.system(size: 15))
                    
                    Button {
                        //MARK: - TODO -  Add to cart
                    } label: {
                        Text("Add to Cart")
                    }
                    .buttonStyle(PrimaryButtonStyle())
                    
                }
                .padding(.horizontal)
                
                Spacer()
            }
        }
    }
}

#Preview {
    ProductDetailView(product: ProductsClient.fetchProducts().first!)
}
