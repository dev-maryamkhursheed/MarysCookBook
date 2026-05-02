//
//  Endpoints.swift
//  MarysCookBook
//
//  Created by Maryam Khursheed on 2025-10-28.
//

enum NetworkEndpoints {
    static let baseURL = "https://www.themealdb.com/api/json/v1/1"
    
    enum Recipe {
        static func details(id: String) -> String {
            "\(baseURL)/lookup.php?i=\(id)"
        }
        
        static let random = "\(baseURL)/random.php"
        static let categories = "\(baseURL)/categories.php"
        
        static func filter(type: String) -> String {
            "\(baseURL)/list.php?\(type)=list"
        }
        static func filterBy(type: String, value: String) -> String {
            "\(baseURL)/filter.php?\(type)=\(value)"
        }
    }
}
