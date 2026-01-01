//
//  BannerImageModifier.swift
//  Ecommerce
//
//  Created by Manyuchi, Carrington C on 2025/12/30.
//

import SwiftUI

extension Image {
    func bannerImageStyle() -> some View {
        self
            .resizable()
            .scaledToFill()
            .frame(height: 250)
            .frame(width: UIScreen.main.bounds.width, height: 250)
            .clipped()
    }
    
    func squareImageStyle() -> some View {
        self
            .resizable()
            .scaledToFit()
            .frame(width: 70, height: 70)
    }
}
