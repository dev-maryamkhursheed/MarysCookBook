//
//  RecipeListView.swift
//  MarysCookBook
//
//  Created by Maryam Khursheed on 2025-10-26.
//

import SwiftUI
import SwiftData

struct RecipeListView: View {
    let type: RecipeListType
    @ObservedObject var savedVM: SavedRecipesViewModel

    @Environment(\.modelContext) private var context
    @StateObject private var vm: RecipeListViewModel

    init(type: RecipeListType, savedVM: SavedRecipesViewModel) {
        self.type = type
        self.savedVM = savedVM
        _vm = StateObject(wrappedValue: RecipeListViewModel(type: type, savedVM: savedVM))
    }

    var body: some View {
        VStack {
            if vm.isLoading {
                ProgressView()
                    .tint(.white)

            } else if let error = vm.errorMessage {
                Text(error)
                    .foregroundColor(.white)

            } else if vm.recipes.isEmpty {
                Text("No recipes found")
                    .foregroundColor(.white.opacity(0.8))

            } else {
                ScrollView {
                    LazyVStack(spacing: 20) {
                        ForEach(vm.recipes) { recipe in
                            NavigationLink {
                                RecipeDetailView(recipeID: recipe.id, savedVM: savedVM)
                            } label: {
                                themedCard(recipe)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 10)
                }
            }
        }
        .background(addAppGradient())
        .task {
            await vm.loadRecipes()
        }
    }

    // MARK: - Themed Card
    @ViewBuilder
    private func themedCard(_ recipe: Recipe) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: 25)
                .fill(.ultraThinMaterial)
                .overlay(
                    LinearGradient(
                        colors: [.orange.opacity(0.25), .pink.opacity(0.25)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    .cornerRadius(25)
                )
                .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 8)

            HStack(spacing: 16) {
                AsyncImage(url: URL(string: recipe.imageUrl ?? "")) { image in
                    image.resizable().scaledToFill()
                } placeholder: {
                    Color.gray.opacity(0.3)
                }
                .frame(width: 110, height: 110)
                .clipShape(RoundedRectangle(cornerRadius: 20))

                VStack(alignment: .leading, spacing: 6) {
                    Text(recipe.name)
                        .font(.headline)
                        .foregroundColor(.white)

                    if let category = recipe.category {
                        Text(category)
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.7))
                    }

                    Spacer()
                }

                Spacer()
            }
            .padding(16)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 150)
    }
}
