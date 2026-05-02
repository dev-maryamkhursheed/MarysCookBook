//
//  TopButtonsViewModel.swift
//  MarysCookBook
//
//  Created by Maryam Khursheed on 2025-10-30.
//

import SwiftUI

@MainActor
class TopButtonViewModel: ObservableObject {
    @Published var isLoading = false
    @Published var errorMessage: String?
  
    @Published var type : String?
    @Published var list: [String] = []
    @MainActor
    func fetchFilterList(type : String) async {
        self.type = type
        isLoading = true
        defer { isLoading = false }

        do {
            let urlString = NetworkEndpoints.Recipe.filter(type: type)
            
            switch type {
            case "i":
                let decoded: IngredientResponse = try await NetworkManager.shared.get(urlString, responseType: IngredientResponse.self)
                list = decoded.meals.map { $0.name }
            case "c":
                let decoded: CategoryResponse = try await NetworkManager.shared.get(urlString, responseType: CategoryResponse.self)
                list = decoded.meals.map { $0.name }
            default:
                let decoded: OriginResponse = try await NetworkManager.shared.get(urlString, responseType: OriginResponse.self)
                list = decoded.meals.map { $0.name }
            }
            
        } catch {
            print("Error fetching list: \(error)")
            errorMessage = error.localizedDescription
            print()
        }
    }
}
