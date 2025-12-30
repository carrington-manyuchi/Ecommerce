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
            .scaledToFit()
            .frame(height: 250)
    }
}
