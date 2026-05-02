//
//  HomeRecipeCardView.swift
//  MarysCookBook
//
//  Created by Maryam Khursheed on 2026-04-30.
//
import SwiftUI
import SwiftData

struct HomeRecipeCardView: View {
    @Environment(\.modelContext) private var context
    @ObservedObject var savedVM: SavedRecipesViewModel
    @StateObject private var vm = HomeRecipeCardViewModel()

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {

            Text(AppStrings.HomeLabels.recipeOfTheDay)
                .font(.system(size: 22, weight: .bold, design: .rounded))
                .foregroundStyle(.white.opacity(0.9))
                .padding(.horizontal)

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

                VStack(spacing: 16) {

                    if vm.isLoading {
                        ProgressView()
                            .tint(.white)
                            .frame(height: 180)
                    } else if let recipe = vm.recipe {

                        AsyncImage(url: URL(string: recipe.imageUrl ?? "")) { image in
                            image.resizable().scaledToFill()
                        } placeholder: {
                            Color.gray.opacity(0.3)
                        }
                        .frame(height: 180)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                        .shadow(radius: 10)

                        Text(recipe.name)
                            .font(.title2.bold())
                            .foregroundStyle(.white)

                        Text(recipe.instructions ?? "")
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.8))
                            .lineLimit(3)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)

                        NavigationLink {
                            RecipeDetailView(recipeID: recipe.id, savedVM: savedVM)
                        } label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 20)
                                    .fill(.ultraThinMaterial)
                                    .overlay(
                                        LinearGradient(
                                            colors: [.orange.opacity(0.25), .pink.opacity(0.25)],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                        .cornerRadius(20)
                                    )
                                    .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 6)

                                Text(AppStrings.HomeLabels.seeRecipeTitle)
                                    .font(.headline)
                                    .foregroundColor(.white)
                                    .padding(.vertical, 12)
                                    .padding(.horizontal, 40)
                            }
                            .frame(height: 50)
                        }

                    } else if let error = vm.errorMessage {
                        Text(error)
                            .foregroundColor(.red)
                            .padding()
                    }
                }
                .padding(30)
            }
            .padding(.horizontal)
        }
        .task {
            await vm.fetchRecipeOfTheDay()
        }
    }
}
