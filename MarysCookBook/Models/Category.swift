//
//  Category.swift
//  MarysCookBook
//
//  Created by Maryam Khursheed on 2025-10-30.
//

import Foundation

// MARK: - CategoryResponse
struct CategoryResponse: Codable {
    let meals: [Category]
}

// MARK: - Category
struct Category: Codable, Identifiable {
    let id = UUID()
    let name: String

    enum CodingKeys: String, CodingKey {
        case name = "strCategory"
    }
}
