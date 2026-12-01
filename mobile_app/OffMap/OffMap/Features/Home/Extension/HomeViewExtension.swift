//
//  HomeViewExtension.swift
//  OffMap
//
//  Created by Govine Rajput on 30/11/26.
//

import SwiftUI

//UI-Elements
extension HomeView {
    
    var banner: some View {
        ZStack(alignment: .bottomLeading) {

            // Background image
            AsyncImage(url: URL(string: bannerImage)) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)

                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()

                case .failure:
                    Image(systemName: "photo")
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)

                @unknown default:
                    EmptyView()
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 240)
            .clipped()

            // Gradient overlay
            LinearGradient(
                colors: [
                    .clear,
                    .black.opacity(0.25),
                    .black.opacity(0.75)
                ],
                startPoint: .top,
                endPoint: .bottom
            )

            // Banner content
            VStack(alignment: .leading, spacing: 8) {

                Text("EXPLORE THE EXTRAORDINARY")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .tracking(2)
                    .foregroundStyle(.white.opacity(0.85))

                Text("Discover the\nReal India.")
                    .font(.system(size: 32, weight: .bold))
                    .foregroundStyle(.white)
                    .fixedSize(horizontal: false, vertical: true)

                Text("Find places worth remembering.")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.9))
                
                CustomButton(title: "Explore India") {
                    
                }
            }
            .padding(24)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .frame(height: 240)
        .clipped()
    }
    
    var exploreCategory: some View {
        VStack(spacing: 8) {
            sectionHeader(title: "Explore by Category") {
                
            }
            
            LazyHStack(spacing: 12) {
                ForEach(categoryData) { category in
                    categoryCard(category: category)
                        .frame(width: 80)
                }
            }
        }
    }
    
    var exploreState: some View {
        VStack(spacing: 8) {
            sectionHeader(title: "Explore by State") {
                
            }
            
            ScrollView(.horizontal, showsIndicators: false) {
                LazyHStack(spacing: 12) {
                    ForEach(stateData) { state in
                        stateCard(state: state)
                        
                    }
                }
            }
        }
    }
    
    private func sectionHeader(
        title: String,
        actionTitle: String = "See All",
        action: @escaping () -> Void
    ) -> some View {
        HStack {
            Text(title)
                .font(.title3.bold())
            
            Spacer()
            
            Button(actionTitle, action: action)
                .font(.callout)
                .foregroundStyle(.blue)
        }
    }
    
    private func categoryCard(
        category: CategoryCardData
    ) -> some View {
        VStack(spacing: 5) {
            Image(systemName: category.icon)
            Text(category.title)
                .font(.caption)
                .bold()
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .minimumScaleFactor(0.8)
        }
        .padding(10)
        .frame(maxWidth: .infinity)
        .aspectRatio(1, contentMode: .fit)
        .background(
            Color(
                red: 243.0 / 255.0,
                green: 230.0 / 255.0,
                blue: 207.0 / 255.0
            )
        )
        .clipShape(
            RoundedRectangle(cornerRadius: 12)
        )
        .contentShape(Rectangle())
        .onTapGesture {
            category.onTap()
        }
    }
    
    private func stateCard(
        state: StateCardData
    ) -> some View {
        ZStack {
            
            //state banner background image
            AsyncImage(url: URL(string: state.backgroundImage)) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                    
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                        .clipShape(
                            RoundedRectangle(cornerRadius: 12)
                        )
                    
                case .failure:
                    Image(systemName: "photo")
                        .foregroundStyle(.secondary)
                    
                @unknown default:
                    EmptyView()
                }
            }
            .frame(width: 200, height: 150)
            .clipped()
            
            Color(.black).opacity(0.2)
                .frame(width: 200, height: 150)
                .clipped()
            
            Text(state.state)
                .font(.system(size: 18, weight: .bold))
                .foregroundStyle(.white)
                .lineLimit(2)
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true)
                .shadow(color: .black.opacity(0.4), radius: 3)
                .frame(
                    maxWidth: .infinity,
                    maxHeight: .infinity,
                    alignment: .bottomLeading
                )
                .padding(12)
        }
        .frame(width: 200, height: 130)
        .clipShape(
            RoundedRectangle(cornerRadius: 12)
        )
        .contentShape(Rectangle())
        .onTapGesture {
            state.onTap()
        }
    }
}

//DATA
extension HomeView {
    var categoryData: [CategoryCardData] {
        [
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
    }
    
    var stateData: [StateCardData] {
        [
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
    }
}
