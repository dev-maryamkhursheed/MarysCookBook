//
//  RecipeCardViewModel.swift
//  MarysCookBook
//
//  Created by Maryam Khursheed on 2026-05-01.
//
import Foundation

@MainActor
class HomeRecipeCardViewModel: ObservableObject {
    @Published var recipe: Recipe?
    @Published var isLoading = false
    @Published var errorMessage: String?

    func fetchRecipeOfTheDay() async {
        isLoading = true
        errorMessage = nil

        let url = NetworkEndpoints.Recipe.random

        do {
            let decoded: RecipeDetailResponse = try await NetworkManager.shared.get(
                url,
                responseType: RecipeDetailResponse.self
            )
            recipe = decoded.meals.first
        } catch {
            errorMessage = "Failed to load recipe of the day"
        }

        isLoading = false
    }
}
