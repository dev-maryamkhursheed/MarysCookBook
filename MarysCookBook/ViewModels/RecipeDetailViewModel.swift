//
//  RecipeDetailViewModel.swift
//  MarysCookBook
//
//  Created by Maryam Khursheed on 2025-10-28.
//

import SwiftUI

@MainActor
class RecipeDetailViewModel: ObservableObject {
    @Published var recipe: Recipe?
    @Published var isLoading = false
    @Published var errorMessage: String?

    @MainActor
    func fetchRecipeDetails(id: String) async {
        isLoading = true
        defer { isLoading = false }

        do {
            let urlString = NetworkEndpoints.Recipe.details(id: id)
            let decoded: RecipeResponse = try await NetworkManager.shared.get(
                urlString,
                responseType: RecipeResponse.self
            )
            
            if let first = decoded.meals.first {
                recipe = first
            }
        } catch {
            print("Error fetching recipe details: \(error)")
            errorMessage = error.localizedDescription
        }
    }
}
