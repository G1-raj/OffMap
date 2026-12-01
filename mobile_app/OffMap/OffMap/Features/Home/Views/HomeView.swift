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
    let destinationLocation: String = "Ellora, Maharahtra"
    
    let categoryData: [CategoryCardData] = [
        CategoryCardData(
            icon: "house",
            title: "Popular \nSpots",
            onTap: {}
        ),
        
        CategoryCardData(
            icon: "mountain.2",
            title: "Hidden \nGems",
            onTap: {}
        ),
        
        CategoryCardData(
            icon: "sun.max",
            title: "Spiritual \nPlaces",
            onTap: {}
        ),
        
        CategoryCardData(
            icon: "leaf",
            title: "Nature &\nWildlife",
            onTap: {}
        )
    ]
    
    let stateData: [StateCardData] = [
        StateCardData(
            backgroundImage: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSCXA4c3bHVnVEozJAqszkKpAy0P8ZrXYoEK1mEf3l5ew&s=10",
            state: "Rajasthan",
            onTap: {}
        ),
        
        StateCardData(
            backgroundImage: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSoxdMizZx9GzMoOVNnqc2W8WyuM0EjlycF4uY0zImwf-jTuhL5l_RiDxAa&s=10",
            state: "Kerla",
            onTap: {}
        ),
        
        StateCardData(
            backgroundImage: "https://cpjlcwamma.cloudimg.io/wp-content/uploads/2026/07/North-Goa-scene.png?width=1180&height=600&func=boundmin&force_format=webp&q=80",
            state: "Goa",
            onTap: {}
        ),
        
        StateCardData(
            backgroundImage: "https://media.assettype.com/outlooktraveller/2024-04/5aae0250-e73c-46d5-bb6d-bd7dcab5419e/shutterstock_1483677443.jpg",
            state: "Uttarakhan",
            onTap: {}
        ),
        
        StateCardData(
            backgroundImage: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT0R2cV3pgjGvGa64kB4Q9lSBlEqmGUS7zX1mZzgkrBjA6PlKDt68JWshY&s=10",
            state: "Jammu & \nKashmir",
            onTap: {}
        ),
    ]
    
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
                        
                        //gem of the day section
                        HiddenGemCard(
                            backgroundImage: backgroundImage,
                            destinationName: destinationName,
                            destinationLocation: destinationLocation
                        ) {
                            navigateToTodaysGem = true
                        }
                        .padding(.bottom, 10)
                        
                        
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
