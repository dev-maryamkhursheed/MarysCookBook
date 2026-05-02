//
//  MarysCookBookApp.swift
//  MarysCookBook
//
//  Created by Maryam Khursheed on 2025-10-20.
//

import SwiftUI
import SwiftData

@main
struct MarysCookBookApp: App {
    init() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithTransparentBackground()
        appearance.titleTextAttributes = [.foregroundColor: UIColor.white]
        appearance.largeTitleTextAttributes = [.foregroundColor: UIColor.white]

        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
    
        let tabAppearance = UITabBarAppearance()
        appearance.configureWithTransparentBackground()

        // Unselected icons
        tabAppearance.stackedLayoutAppearance.normal.iconColor = .white
        tabAppearance.inlineLayoutAppearance.normal.iconColor = .white
        tabAppearance.compactInlineLayoutAppearance.normal.iconColor = .white

        // Selected icons
        tabAppearance.stackedLayoutAppearance.selected.iconColor = .white
        tabAppearance.inlineLayoutAppearance.selected.iconColor = .white
        tabAppearance.compactInlineLayoutAppearance.selected.iconColor = .white

        // Optional: remove default shadow line
        tabAppearance.shadowColor = .clear

        UITabBar.appearance().standardAppearance = tabAppearance
        UITabBar.appearance().scrollEdgeAppearance = tabAppearance
    
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: SavedRecipe.self)    }
}
