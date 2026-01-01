//
//  EcommerceApp.swift
//  Ecommerce
//
//  Created by Manyuchi, Carrington C on 2025/12/30.
//

import SwiftUI

@main
struct EcommerceApp: App {
    @State var favoritesManager = FavoritesManager()
    
    var body: some Scene {
        WindowGroup {
            TabView {
                HomeView()
                    .tabItem {
                        Image(systemName: "house.fill")
                        Text("Home")
                    }
                CartView()
                    .tabItem {
                        Image(systemName: "cart.fill")
                        Text("Cart")
                    }
                FavoritesView()
                    .tabItem {
                        Image(systemName: "heart.fill")
                        Text("Favorites")
                    }
            }
            .environment(favoritesManager)
            .preferredColorScheme(.light)
        }
    }
}
