//
//  View+Extension.swift
//  Ecommerce
//
//  Created by Manyuchi, Carrington C on 2025/12/30.
//

import SwiftUI

extension View {
    func centeredHorizontally() -> some View {
        HStack {
            Spacer()
            self
            Spacer()
        }
    }
    
    func aligned(_ alignment: Alignment) -> some View {
        frame(maxWidth: .infinity, alignment: alignment)
    }
    
    
}
