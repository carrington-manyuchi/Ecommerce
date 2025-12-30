//
//  HomeView.swift
//  Ecommerce
//
//  Created by Manyuchi, Carrington C on 2025/12/30.
//

import SwiftUI

struct HomeView: View {
    
    fileprivate var NavigationBannerView: some View {
        HStack {
            Text("Ecommerce App")
                .aligned(.center)
                .font(.system(size: 16, weight: .semibold))
        }
        .overlay(alignment: .trailing, content: {
            Button {
                //MARK: - TODO - Cart - Button
            } label: {
                ZStack {
                    Image(systemName: "cart.fill")
                        .foregroundStyle(.black)
                    ZStack {
                        Circle()
                        Text("12")
                            .foregroundStyle(.white)
                            .font(.system(size: 14))
                    }
                    .offset(CGSize(width: 10, height: -10))
                }
            }
        })
        .padding(.horizontal)
    }
    
    var body: some View {
        NavigationStack {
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
                            ProductGridView()
                        } label: {
                            Text("View All")
                                .font(.system(size: 15, weight: .semibold))
                        }
                    }
                    .padding(.top)
                    
                    
                    ScrollView(.horizontal) {
                        VStack(alignment: .leading, spacing: 5) {
                            Image("backpack")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 150, height: 150)
                                .clipShape(UnevenRoundedRectangle(
                                        cornerRadii: .init(topLeading: 15,
                                                           bottomLeading: 0,
                                                           bottomTrailing: 0,
                                                           topTrailing: 15)))
                            
                            Group {
                                
                                Text("Title")
                                    .font(.system(size: 15, weight: .semibold))
                                
                                Text("R450.99")
                                    .font(.system(size: 15))
                                
                                HStack {
                                    Image(systemName: "star.fill")
                                        .foregroundStyle(.yellow)
                                        .font(.system(size: 14))
                                    
                                    Text("4.7")
                                        .font(.system(size: 14))
                                }
                            }
                            .padding(.horizontal, 5)
                            Spacer()
                        }
                        .frame(width: 150, height: 270)
                        .overlay(alignment: .topTrailing, content: {
                            Button {
                                //MARK: - Favorites - likes
                            } label: {
                                Image(systemName: "heart")
                            }
                            .padding(8)

                        })
                        .overlay {
                            RoundedRectangle(cornerRadius: 15)
                                .stroke(Color(uiColor: UIColor.lightGray).opacity(0.4), lineWidth: 1)
                        }
                    }
                }
                .padding(.horizontal)
            }
            Spacer()
        }
    }
}

#Preview {
    HomeView()
}
