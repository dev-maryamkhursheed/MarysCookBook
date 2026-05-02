//
//  SavedRecipe.swift
//  MarysCookBook
//
//  Created by Maryam Khursheed on 2026-04-14.
//
import Foundation
import SwiftData

@Model
class SavedRecipe {
    @Attribute(.unique) var id: String
    var name: String
    var category: String?
    var area: String?
    var instructions: String?
    var thumbnail: String?
    var ingredients: [String]

    init(id: String, name: String, category: String?, area: String?, instructions: String?, thumbnail: String?, ingredients: [String]) {
        self.id = id
        self.name = name
        self.category = category
        self.area = area
        self.instructions = instructions
        self.thumbnail = thumbnail
        self.ingredients = ingredients
    }
}
