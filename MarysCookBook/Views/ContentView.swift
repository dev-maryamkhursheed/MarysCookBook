//
//  ContentView.swift
//  MarysCookBook
//
//  Created by Maryam Khursheed on 2025-10-20.
//

import SwiftUI
import SwiftUI

struct ContentView: View {
    @StateObject private var savedVM = SavedRecipesViewModel()

    var body: some View {
        ZStack {
            TabView {
                HomeView(savedVM: savedVM)
                    .tabItem {
                        Image(systemName: "house")
                     
                    }

                SavedRecipesView(savedVM: savedVM)
                    .tabItem {
                        Image(systemName: "bookmark")
            
                    }

                ProfileView()
                    .tabItem {
                        Image(systemName: "person")
    
                    }
            }
            .tint(.white)
            .preferredColorScheme(.dark)
        }
    }
}
func addAppGradient () -> some View {
    // Gradient in background, safe area ignored.
    LinearGradient(
        colors: [.gray, .yellow],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    .ignoresSafeArea()
}

#Preview {
    ContentView()

}
