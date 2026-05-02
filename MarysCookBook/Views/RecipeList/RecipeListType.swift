//
//  RecipeListType.swift
//  MarysCookBook
//
//  Created by Maryam Khursheed on 2026-04-29.
//

import Foundation

enum RecipeListType {
    case category(String)
    case ingredient(String)
    case origin(String)
    case saved
}

extension RecipeListType {
    var title: String {
        switch self {
        case .category(let name):
            return name
        case .ingredient(let name):
            return name
        case .origin(let name):
            return name
        case .saved:
            return "Saved Recipes"
        }
    }
}
