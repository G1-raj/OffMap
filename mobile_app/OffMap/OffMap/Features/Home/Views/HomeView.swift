//
//  HomeView.swift
//  OffMap
//
//  Created by Govine Rajput on 30/11/26.
//

import SwiftUI

struct HomeView: View {
    
    @State private var navigateToNotifications: Bool = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                //add appbar
                AppBar {
                    
                }
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 8) {
                        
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
        }
    }
}

#Preview {
    HomeView()
}
