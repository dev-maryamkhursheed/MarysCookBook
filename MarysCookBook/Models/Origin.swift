//
//  Origin.swift
//  MarysCookBook
//
//  Created by Maryam Khursheed on 2025-10-30.
//

import Foundation

// MARK: - AreaResponse
struct OriginResponse: Codable {
    let meals: [Origin]
}

// MARK: - Area
struct Origin: Codable, Identifiable {
    let id = UUID()
    let name: String

    enum CodingKeys: String, CodingKey {
        case name = "strArea"
    }
}
