//
//  AppBar.swift
//  OffMap
//
//  Created by Govine Rajput on 30/11/26.
//

import SwiftUI

struct AppBar: View {
    
    let toNotification: () -> Void
    
    var body: some View {
        HStack(spacing: 18) {
            
            //app name
            Text("OffMap")
                .font(.title2)
                .fontWeight(.bold)
            
            Spacer()
            
            //navigate to notification
            Button {
                toNotification()
            } label: {
                Image(systemName: "bell")
                    .font(.system(size: 22))
                    .foregroundStyle(.primary)
            }
            .buttonStyle(.plain)
            
            //profile
            
        }
        .padding(.horizontal, 24)
        .frame(maxWidth: 600)
        .frame(maxWidth: .infinity)
        .frame(height: 60)
        .background(.white)
    }
}

#Preview {
    AppBar {
        print("Navigate to notificaiton screen")
    }
}
