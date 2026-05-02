//
//  RecipeSearchTypeListView.swift
//  MarysCookBook
//
//  Created by Maryam Khursheed on 2025-10-27.
//

import SwiftUI

struct FilterListView: View {
    let type: String
    @StateObject private var viewModel = TopButtonViewModel()
    @ObservedObject var savedVM: SavedRecipesViewModel

    var body: some View {
        ZStack {
            addAppGradient()

            List(viewModel.list, id: \.self) { item in
                NavigationLink {
                    RecipeListView(
                        type: mapToListType(item),
                        savedVM: savedVM
                    )
                } label: {
                    Text(item)
                        .foregroundColor(.white)
                        .padding(.vertical, 6)
                }
                .listRowBackground(Color.clear)
            }
            .scrollContentBackground(.hidden)
            .navigationTitle(title)
            .task {
                await viewModel.fetchFilterList(type: type)
            }
        }
    }

    private var title: String {
        switch type {
        case "c": return "Categories"
        case "i": return "Ingredients"
        case "a": return "Origins"
        default: return "List"
        }
    }

    private func mapToListType(_ item: String) -> RecipeListType {
        switch type {
        case "c": return .category(item)
        case "i": return .ingredient(item)
        case "a": return .origin(item)
        default: return .category(item)
        }
    }
}
