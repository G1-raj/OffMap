//
//  HiddenGemCard.swift
//  OffMap
//
//  Created by Govine Rajput on 30/11/26.
//

import SwiftUI

struct HiddenGemCard: View {
    
    let backgroundImage: String
    let destinationName: String
    let destinationLocation: String
    let navigateToGemOfTheDay: () -> Void
    
    var body: some View {
        ZStack {
            
            //background image
            AsyncImage(url: URL(string: backgroundImage)) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                    
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                    
                case .failure:
                    Image(systemName: "photo")
                        .foregroundStyle(.secondary)
                    
                @unknown default:
                    EmptyView()
                }
            }
            
            //blur on image
            Color(.black).opacity(0.3)
            
            //content
            HStack(alignment: .bottom) {
                VStack(alignment: .leading) {
                    
                    HStack(spacing: 6) {
                        Image(systemName: "sparkles")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundStyle(.white)
                        
                        Text("Hidden Gem of the Day")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundStyle(.white)
                    }
                    
                    
                    Text(destinationName)
                        .font(.title2)
                        .bold()
                        .foregroundStyle(.white)
                        .lineLimit(1)
                        
                    
                    Text(destinationLocation)
                        .font(.callout)
                        .foregroundStyle(.white)
                        .lineLimit(1)
                }
                
                Spacer()
                
                Button {
                    navigateToGemOfTheDay()
                } label: {
                    Image(systemName: "arrow.right")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundStyle(.primary)
                        .frame(width: 40, height: 40)
                        .glassEffect(.regular, in: Circle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Explore hidden gem")
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 12)
            
            
        }
        .frame(maxWidth: .infinity)
        .frame(height: 110)
        .clipShape(
            RoundedRectangle(cornerRadius: 18)
        )
    }
}

#Preview {
    HiddenGemCard(
        backgroundImage: "https://temple.yatradham.org/public/Product/temple/temple_H2e86oOy_202506241358350.webp",
        destinationName: "Kailasa Temple",
        destinationLocation: "Ellora, Maharahtra"
    ) {
        
    }
}
