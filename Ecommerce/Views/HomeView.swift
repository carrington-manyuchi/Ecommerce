//
//  ContentView.swift
//  Ecommerce
//
//  Created by Manyuchi, Carrington C on 2025/12/30.
//

import SwiftUI

struct HomeView: View {
    
    fileprivate var NavigationBarView: some View {
        
        HStack {
            Text("Ecommerce App")
                .font(.system(size: 16, weight: .semibold))
                .centeredHorizontally()
        }
        .overlay(alignment: .trailing) {
            Button {
                //MARK: - TODO - Cart Button
            } label: {
                ZStack {
                    Image(systemName: "cart.fill")
                        .foregroundStyle(.black)
                    
                    
                    ZStack {
                        Circle()
                        Text("1")
                            .foregroundStyle(.white)
                            .font(.system(size: 14))
                        
                    }
                    .offset(CGSize(width: 10, height: -10))
                }
            }
        }
    }
    
    var body: some View {
        VStack {
            NavigationBarView
            Spacer()
        }
        .padding()
    }
}

#Preview {
    HomeView()
}
