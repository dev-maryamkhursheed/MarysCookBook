//
//  RecipeListViewModel.swift
//  MarysCookBook
//
//  Created by Maryam Khursheed on 2026-04-29.
//

import SwiftUI

@MainActor
class RecipeListViewModel: ObservableObject {
    @Published var recipes: [Recipe] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    let type: RecipeListType
    let savedVM: SavedRecipesViewModel

    init(type: RecipeListType, savedVM: SavedRecipesViewModel) {
        self.type = type
        self.savedVM = savedVM
    }

    func loadRecipes() async {
        isLoading = true
        defer { isLoading = false }

        do {
            switch type {

            case .category(let name):
                let url = NetworkEndpoints.Recipe.filterBy(type: "c", value: name)
                let decoded: RecipeListResponse = try await NetworkManager.shared.get(url, responseType: RecipeListResponse.self)
                recipes = decoded.meals

            case .ingredient(let name):
                let url = NetworkEndpoints.Recipe.filterBy(type: "i", value: name)
                let decoded: RecipeListResponse = try await NetworkManager.shared.get(url, responseType: RecipeListResponse.self)
                recipes = decoded.meals

            case .origin(let name):
                let url = NetworkEndpoints.Recipe.filterBy(type: "a", value: name)
                let decoded: RecipeListResponse = try await NetworkManager.shared.get(url, responseType: RecipeListResponse.self)
                recipes = decoded.meals

            case .saved:
                
                recipes = savedVM.savedRecipes.map { $0.toRecipe() }
            }

        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
