//
//  ProductGridView.swift
//  Ecommerce
//
//  Created by Manyuchi, Carrington C on 2025/12/30.
//

import SwiftUI

struct ProductGridView: View {
    @State var viewModel: ProductGridViewModel
    
    init(filter: ProductFilter) {
        self.viewModel = ProductGridViewModel(filter: filter)
    }
    
    var body: some View {
        
        VStack {
            TwoColumnGrid {
                ForEach(viewModel.products) { product in
                    ProductRowView(product: product)
                }
            }
        }
    }
}

#Preview {
    ProductGridView(filter: .all)
        .environment(FavoritesManager())
}
