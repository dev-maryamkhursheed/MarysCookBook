//
//  RecipeCardView.swift
//  MarysCookBook
//
//  Created by Maryam Khursheed on 2025-10-26.
//
import SwiftUI
import SwiftData

struct RecipeCardView: View {
    let recipe: Recipe
    @ObservedObject var savedVM: SavedRecipesViewModel
    @Environment(\.modelContext) private var context

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {

            AsyncImage(url: URL(string: recipe.imageUrl ?? "")) { image in
                image.resizable().scaledToFill()
            } placeholder: {
                Color.gray.opacity(0.3)
            }
            .frame(height: 180)
            .clipShape(RoundedRectangle(cornerRadius: 20))

            Text(recipe.name)
                .font(.headline)
                .foregroundColor(.white)

            HStack {
                Spacer()

                let isSaved = savedVM.isSaved(recipeID: recipe.id)

                Button {
                    if isSaved {
                        savedVM.remove(recipeID: recipe.id, context: context)
                    } else {
                        savedVM.save(recipe: recipe, context: context)
                    }
                } label: {
                    Image(systemName: isSaved ? "heart.fill" : "heart")
                        .foregroundColor(isSaved ? .red : .white)
                }
                .buttonStyle(.plain)
            }
        }
        .padding()
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }
}
