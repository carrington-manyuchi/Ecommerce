//
//  CartManager.swift
//  Ecommerce
//
//  Created by Manyuchi, Carrington C on 2026/01/01.
//

import Foundation
import SwiftUI

@Observable
class CartManager {
    var productsInCart: [ProductInCart] = []
    var addToCartAlert: Bool = false
    
    var displayTotalCartQuantity: Int {
        var totalQuantity = 0
        for productInCart in productsInCart {
            totalQuantity += productInCart.quantity
        }
        return totalQuantity
    }
    
    func addToCart(product: Product) {
        if let indexOfroductInCart = productsInCart.firstIndex(where: {  $0.id == product.id  }) {
            let currentQuantity = productsInCart[indexOfroductInCart].quantity
            let newQuantity = currentQuantity + 1
            let updatedProductInCart = ProductInCart(product: product, quantity: newQuantity)
            productsInCart[indexOfroductInCart] = updatedProductInCart
        } else {
            productsInCart.append(ProductInCart(product: product, quantity: 1))
        }
        addToCartAlert = true
    }
}
