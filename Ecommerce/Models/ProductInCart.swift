//
//  ProductInCart.swift
//  Ecommerce
//
//  Created by Manyuchi, Carrington C on 2026/01/01.
//

import Foundation
import SwiftUI


struct ProductInCart: Identifiable {
    var id: String {
        product.id
    }
    
    let product: Product
    var quantity: Int
}
