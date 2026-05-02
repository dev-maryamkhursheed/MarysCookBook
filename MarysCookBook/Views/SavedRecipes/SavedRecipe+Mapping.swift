//
//  SavedRecipe+Mapping.swift
//  MarysCookBook
//
//  Created by Maryam Khursheed on 2026-04-29.
//

import Foundation
import SwiftUI

extension SavedRecipe {
    func toRecipe() -> Recipe {
        Recipe(
            id: self.id,
            name: self.name,
            imageUrl: self.thumbnail,
            category: self.category,
            area: self.area,
            instructions: self.instructions,
            ingredients: self.ingredients
        )
    }
}
