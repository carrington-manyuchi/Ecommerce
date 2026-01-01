//
//  HomeViewModel.swift
//  Ecommerce
//
//  Created by Manyuchi, Carrington C on 2025/12/30.
//

import Foundation

@Observable
class HomeViewModel {
    
    
    var showAllProducts: Bool = false
    
    func fetchProducts( filter: ProductFilter) -> [Product] {
        switch filter {
        case .all:
            return ProductsClient.fetchProducts()
        case .isFeatured:
            return ProductsClient.fetchProducts().filter { $0.isFeatured }
        case .highlyRated:
            return ProductsClient.fetchProducts().filter { $0.rating > 4 }
        }
    }
}
