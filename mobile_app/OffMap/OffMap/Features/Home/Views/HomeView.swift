//
//  HomeView.swift
//  OffMap
//
//  Created by Govine Rajput on 30/11/26.
//

import SwiftUI

struct CategoryCardData: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
    let onTap: () -> Void
}

struct StateCardData: Identifiable {
    let id = UUID()
    let backgroundImage: String
    let state: String
    let onTap: () -> Void
}

struct HomeView: View {
    
    let backgroundImage: String = "https://temple.yatradham.org/public/Product/temple/temple_H2e86oOy_202506241358350.webp"
    let destinationName: String = "Kailasa Temple"
    let destinationLocation: String = "Ellora, Maharashtra"
    
    let bannerImage: String = "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTWiZubvwF2P-hN2e3eXybHtDJ2lG0AroeHuzV_qa56bobUaIsqlkhxGjs&s=10"
    
    
    @State private var navigateToNotifications: Bool = false
    @State private var navigateToTodaysGem: Bool = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                //add appbar
                AppBar {
                    navigateToNotifications = true
                }
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 8) {
                        
                        banner
                            .padding(.horizontal, -24)
                            .padding(.bottom, 20)
                        
                        //gem of the day section
                        HiddenGemCard(
                            backgroundImage: backgroundImage,
                            destinationName: destinationName,
                            destinationLocation: destinationLocation
                        ) {
                            navigateToTodaysGem = true
                        }
                        .padding(.bottom, 20)
                        
                        
                        //category section
                        exploreCategory
                            .padding(.bottom, 20)
                        
                        //state section
                        exploreState
                        
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 32)
                    .padding(.bottom, 24)
                    .frame(maxWidth: 500)
                    .frame(maxWidth: .infinity)
                }
                .scrollDismissesKeyboard(.interactively)
                .background(.background)
                .toolbar(.hidden, for: .navigationBar)
            }
            .navigationDestination(isPresented: $navigateToNotifications) {
                
            }
            .navigationDestination(isPresented: $navigateToTodaysGem) {
                
            }
        }
    }
}

#Preview {
    HomeView()
}
