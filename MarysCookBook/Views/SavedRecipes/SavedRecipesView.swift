//
//  SaveRecipesView.swift
//  MarysCookBook
//
//  Created by Maryam Khursheed on 2025-10-26.
//

import SwiftUI

struct SavedRecipesView: View {
    @ObservedObject var savedVM: SavedRecipesViewModel

    var body: some View {
        NavigationStack {
            RecipeListView(type: .saved, savedVM: savedVM)
                .navigationTitle("Saved Recipes")
                .navigationBarTitleDisplayMode(.inline)
        }
    }
}
