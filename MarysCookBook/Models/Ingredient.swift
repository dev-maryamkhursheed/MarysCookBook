//
//  Ingredient.swift
//  MarysCookBook
//
//  Created by Maryam Khursheed on 2025-10-30.
//

import Foundation

// MARK: - IngredientResponse
struct IngredientResponse: Codable {
    let meals: [Ingredient]
}

// MARK: - Ingredient

struct Ingredient: Codable, Identifiable {
    var id: String
    var name: String
    var description: String?
    var thumbnail: String?
    var type: String?
    
    enum CodingKeys: String, CodingKey {
        case id = "idIngredient"
        case name = "strIngredient"
        case description = "strDescription"
        case thumbnail = "strThumb"
        case type = "strType"
    }
    
}
