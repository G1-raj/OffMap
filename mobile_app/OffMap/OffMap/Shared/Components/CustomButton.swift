//
//  CustomButton.swift
//  OffMap
//
//  Created by Govine Rajput on 01/12/26.
//

import SwiftUI

struct CustomButton: View {
    
    let title: String
    let onPress: () -> Void
    
    var body: some View {
        Button(action: onPress) {
            HStack(spacing: 8) {
                Text(title)
                    .lineLimit(1)
                    .foregroundStyle(.white)
                
                Image(systemName: "arrow.right")
                    .foregroundStyle(.white)
            }
            .padding(10)
            .frame(width: 150, height: 40)
            .background(
                Color(
                    red: 23.0 / 255.0,
                    green: 56.0 / 255.0,
                    blue: 34.0 / 255.0
                )
            )
            .clipShape(RoundedRectangle(cornerRadius: 25))
        }
    }
}

#Preview {
    CustomButton(title: "Explore India") {
        
    }
}
