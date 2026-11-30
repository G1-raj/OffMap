//
//  HomeView.swift
//  OffMap
//
//  Created by Govine Rajput on 30/11/26.
//

import SwiftUI

struct HomeView: View {
    
    let backgroundImage: String = "https://temple.yatradham.org/public/Product/temple/temple_H2e86oOy_202506241358350.webp"
    let destinationName: String = "Kailasa Temple"
    let destinationLocation: String = "Ellora, Maharahtra"
    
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
                        HiddenGemCard(
                            backgroundImage: backgroundImage,
                            destinationName: destinationName,
                            destinationLocation: destinationLocation
                        ) {
                            navigateToTodaysGem = true
                        }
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
