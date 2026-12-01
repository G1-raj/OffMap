//
//  HomeViewExtension.swift
//  OffMap
//
//  Created by Govine Rajput on 30/11/26.
//

import SwiftUI

extension HomeView {
    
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
