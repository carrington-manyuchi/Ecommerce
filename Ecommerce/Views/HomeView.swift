//
//  HomeView.swift
//  Ecommerce
//
//  Created by Manyuchi, Carrington C on 2025/12/30.
//

import SwiftUI

struct HomeView: View {
    @Environment(CartManager.self) var cartManager: CartManager
    @Environment(TabManager.self) var tabManager: TabManager
    
    @State var viewModel = HomeViewModel()
    
    fileprivate var NavigationBannerView: some View {
        HStack {
            Text("Ecommerce App")
                .aligned(.center)
                .font(.system(size: 16, weight: .semibold))
        }
        .overlay(alignment: .trailing, content: {
            Button {
                //MARK: - TODO - Cart - Button
                tabManager.selectedTab = 2
            } label: {
            
                ZStack {
                    Image(systemName: "cart.fill")
                        .foregroundStyle(.black)
                    if cartManager.displayTotalCartQuantity > 0 {
                        ZStack {
                            Circle()
                            Text("\(cartManager.displayTotalCartQuantity)")
                                .foregroundStyle(.white)
                                .font(.system(size: 14))
                        }
                        .offset(CGSize(width: 10, height: -10))
                    }
                   
                }
            }
        })
        .padding(.horizontal)
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack {
                    NavigationBannerView
                    Image("banner")
                        .bannerImageStyle()
                    
                    VStack {
                        HStack {
                            Text("Featured")
                                .font(.system(size: 15, weight: .semibold))
                                .aligned(.leading)
                            
                            NavigationLink {
                                ProductGridView(filter: .isFeatured)
                            } label: {
                                Text("View All")
                                    .font(.system(size: 15, weight: .semibold))
                            }
                        }
                        .padding(.horizontal)
                        .padding(.top)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack {
                                ForEach(viewModel.fetchProducts(filter: .isFeatured)) { product in
                                    ProductRowView(product: product)
                                }
                            }
                            .padding(.horizontal, 5)
                        }
                        
                        HStack {
                            Text("Highly Rated")
                                .font(.system(size: 15, weight: .semibold))
                                .aligned(.leading)
                            
                            NavigationLink {
                                ProductGridView(filter: .all)
                            } label: {
                                Text("View All")
                                    .font(.system(size: 15, weight: .semibold))
                            }
                            
                        }
                        .padding(.horizontal)
                        .padding(.top)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack {
                                ForEach(viewModel.fetchProducts(filter: .highlyRated)) { product in
                                    ProductRowView(product: product)
                                }
                            }
                            .padding(.horizontal, 5) 
                        }
                    }
                    
                    
                    Button {
                        viewModel.showAllProducts = true
                    } label: {
                        Text("See Full Catalogue")
                           
                    }
                    .buttonStyle(PrimaryButtonStyle())
                    .padding()

                    
                }
            }
            .navigationDestination(isPresented: $viewModel.showAllProducts) {
                ProductGridView(filter: .all)
            }
        }
    }
}

#Preview {
    HomeView()
        .environment(CartManager())
        .environment(TabManager())
        .environment(FavoritesManager())
}
