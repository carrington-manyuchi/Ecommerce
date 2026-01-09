//
//  CartView.swift
//  Ecommerce
//
//  Created by Manyuchi, Carrington C on 2025/12/31.
//

import SwiftUI

struct CartView: View {
    @Environment(CartManager.self) var cartManager: CartManager
    
    fileprivate func cartRow(productInCart: ProductInCart) -> some View {
        HStack {
            Image(productInCart.product.image)
                .squareImageStyle()
            
            VStack(alignment: .leading) {
                Text(productInCart.product.title)
                    .font(.system(size: 15))
                    .padding(.bottom, 1)
                
                Text("\(productInCart.product.displayPrice)")
                    .font(.system(size: 15))
                
                Stepper("Quantity \(productInCart.quantity)") {
                    cartManager.addToCart(product: productInCart.product)
                } onDecrement: {
                    cartManager.removeFromCart(product: productInCart.product)
                }
            }
        }
    }
    
    var body: some View {
        VStack {
            List {
                ForEach(cartManager.productsInCart) { productInCart in
                    cartRow(productInCart: productInCart)
                }
            }
            
            VStack {
                Divider()
                HStack {
                    Text("Total: \(cartManager.displayTotalCartQuantity) items")
                        .font(.system(size: 16))
                        .aligned(.leading)
                    
                    Text("\(cartManager.displayTotalCartPrice)")
                        .font(.system(size: 16, weight: .bold))
                }
                .padding(.horizontal)
                .padding(.vertical, 30)
            }
        }
    }
}

#Preview {
    CartView()
        .environment(CartManager())
}
