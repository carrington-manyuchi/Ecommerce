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
        productsInCart.reduce(0) { $0 + $1.quantity }
    }
    
    
    var displayTotalCartPrice: String {
        let totalPrice = productsInCart.reduce(0) { $0 + ($1.product.price * $1.quantity) }
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        return formatter.string(from: totalPrice as NSNumber) ?? "R0.00"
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
    }
    
    func removeFromCart(product: Product) {
        if let indexOfroductInCart = productsInCart.firstIndex(where: {  $0.id == product.id  }) {
            let currentQuantity = productsInCart[indexOfroductInCart].quantity
            if currentQuantity > 1 {
                let newQuantity = currentQuantity - 1
                let updatedProductInCart = ProductInCart(product: product, quantity: newQuantity)
                productsInCart[indexOfroductInCart] = updatedProductInCart
            }  else {
                productsInCart.remove(at: indexOfroductInCart)
            }
        }
    }
}
