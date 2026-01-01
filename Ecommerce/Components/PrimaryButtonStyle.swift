//
//  PrimaryButtonStyle.swift
//  Ecommerce
//
//  Created by Manyuchi, Carrington C on 2025/12/30.
//

import Foundation
import SwiftUI


struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration
            .label
            .foregroundStyle(.white)
            .font(.system(size: 15, weight: .bold))
            .aligned(.center)
            .frame(height: 45)
            .background(.blue)
            .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}
