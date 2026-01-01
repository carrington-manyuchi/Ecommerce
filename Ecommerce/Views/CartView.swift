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
                    //MARK: - TODO Increment
                } onDecrement: {
                    //MARK: - TODO - Decrement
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
        }
    }
}

#Preview {
    CartView()
        .environment(CartManager())
}
