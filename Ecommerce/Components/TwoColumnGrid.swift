//
//  TwoColumnGrid.swift
//  Ecommerce
//
//  Created by Manyuchi, Carrington C on 2025/12/31.
//

import Foundation
import SwiftUI


struct TwoColumnGrid<Content: View>: View {
    @ViewBuilder var content: () -> Content

    let columns: [GridItem] = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body:  some View {
        ScrollView {
            LazyVGrid(columns: columns) {
                content()
            }
        }
    }
}
