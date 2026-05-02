//
//  SavedRecipeViewModel.swift
//  MarysCookBook
//
//  Created by Maryam Khursheed on 2026-04-22.
//

import SwiftData
import Foundation

@MainActor
class SavedRecipesViewModel: ObservableObject {

    @Published var savedRecipes: [SavedRecipe] = []

    func load(context: ModelContext) {
        let descriptor = FetchDescriptor<SavedRecipe>()
        savedRecipes = (try? context.fetch(descriptor)) ?? []
    }

    func save(recipe: Recipe, context: ModelContext) {
        if isSaved(recipeID: recipe.id) { return }

        let saved = SavedRecipe(
            id: recipe.id,
            name: recipe.name,
            category: recipe.category,
            area: recipe.area,
            instructions: recipe.instructions,
            thumbnail: recipe.imageUrl,
            ingredients: recipe.ingredientList
        )

        context.insert(saved)
        try? context.save()

        savedRecipes.append(saved)
    }

    func remove(recipeID: String, context: ModelContext) {
        let descriptor = FetchDescriptor<SavedRecipe>(
            predicate: #Predicate { $0.id == recipeID }
        )

        if let result = try? context.fetch(descriptor).first {
            context.delete(result)
            try? context.save()
            savedRecipes.removeAll { $0.id == recipeID }
        }
    }

    func isSaved(recipeID: String) -> Bool {
        savedRecipes.contains { $0.id == recipeID }
    }
}
