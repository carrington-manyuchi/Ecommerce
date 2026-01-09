//
//  ProductDetailView.swift
//  Ecommerce
//
//  Created by Manyuchi, Carrington C on 2025/12/31.
//

import SwiftUI

struct ProductDetailView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(CartManager.self) var cartManager: CartManager
    let product: Product
    
    var body: some View {
        
        @Bindable var cartManager = cartManager
        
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
                        cartManager.addToCart(product: product)
                        cartManager.addToCartAlert = true
                    } label: {
                        Text("Add to Cart")
                    }
                    .buttonStyle(PrimaryButtonStyle())
                    
                }
                .padding(.horizontal)
                
                Spacer()
            }
             .alert("Added To Cart", isPresented: $cartManager.addToCartAlert) {
                 Button("Ok") {
                     dismiss()
                 }
            } message: {
                Text("You have added \(product.title) to your cart")
            }

        }
    }
}

#Preview {
    ProductDetailView(product: ProductsClient.fetchProducts().first!)
        .environment(CartManager())
}
