//
//  RecipeDetailView.swift
//  MarysCookBook
//
//  Created by Maryam Khursheed on 2025-10-26.
//

//
//struct RecipeDetailView: View {
//    
//    let recipeID: Int
//    @StateObject private var viewModel = RecipeDetailViewModel()
//    
//    var body: some View {
//        VStack {
//            Text("Recipe Details")
//                .font(.title)
//
//        }
//        .navigationTitle("Recipe")
//        .navigationBarTitleDisplayMode(.inline)
//    }
//}
import Foundation
import SwiftUI




//struct RecipeDetailView: View {
//    let recipeID: Int
//    @StateObject private var viewModel = RecipeDetailViewModel()
//    
//    @Environment(\.modelContext) private var context
//    @State private var savedVM: SavedRecipesViewModel?
//
//    
//    var body: some View {
//        ZStack {
//            // Background gradient
//            addAppGradient()
//            
//            if viewModel.isLoading {
//                ProgressView("Loading Recipe...")
//                    .foregroundStyle(.white)
//            } else if let recipe = viewModel.recipe {
//                ScrollView(showsIndicators: false) {
//                    VStack(spacing: 24) {
//                        
//                        // MARK: - Header Image Section
//                        ZStack(alignment: .bottomLeading) {
//                            AsyncImage(url: URL(string: recipe.imageUrl ?? "")) { image in
//                                image
//                                    .resizable()
//                                    .scaledToFill()
//                                    .frame(maxWidth: .infinity)
//                                    .frame(height: 300)
//                                    .clipShape(RoundedRectangle(cornerRadius: 25))
//                                    .shadow(radius: 10)
//                            } placeholder: {
//                                RoundedRectangle(cornerRadius: 25)
//                                    .fill(.ultraThinMaterial)
//                                    .frame(height: 300)
//                                    .overlay(
//                                        ProgressView().tint(.white)
//                                    )
//                            }
//                            
//                            // Overlay gradient
//                            LinearGradient(
//                                colors: [.black.opacity(0.6), .clear],
//                                startPoint: .bottom,
//                                endPoint: .top
//                            )
//                            .clipShape(RoundedRectangle(cornerRadius: 25))
//                            
//                            // Text overlay
//                            VStack(alignment: .leading, spacing: 6) {
//                                Text(recipe.name)
//                                    .font(.title.bold())
//                                    .foregroundStyle(.white)
//                                
//                                Label("30 min", systemImage: "clock")
//                                    .font(.subheadline)
//                                    .foregroundStyle(.white.opacity(0.9))
//                            }
//                            .padding()
//                        }
//                        .padding(.horizontal)
//                        
//                        // MARK: - Instructions Section
//                        VStack(alignment: .leading, spacing: 12) {
//                            Text("Instructions")
//                                .font(.title3.bold())
//                                .foregroundStyle(.white)
//                            
//                            Text(recipe.instructions ?? "No Instruction")
//                                .font(.body)
//                                .foregroundStyle(.white.opacity(0.9))
//                                .lineSpacing(6)
//                        }
//                        .padding()
//                        .background(.ultraThinMaterial)
//                        .clipShape(RoundedRectangle(cornerRadius: 25))
//                        .padding(.horizontal)
//                        
//                        Spacer(minLength: 40)
//                    }
//                    .padding(.top)
//                }
//            } else if let error = viewModel.errorMessage {
//                Text(error)
//                    .foregroundColor(.red)
//                    .padding()
//            } else {
//                Text("No recipe found")
//                    .foregroundStyle(.white)
//            }
//        }
//        .navigationBarTitleDisplayMode(.inline)
//        .task {
//            await viewModel.fetchRecipeDetails(id: recipeID)
//        }
//    }
//}

//
//struct RecipeDetailView: View {
//    let recipeID: Int
//    @StateObject private var viewModel = RecipeDetailViewModel()
//    
//    var body: some View {
//        Text("Testing...")
//        
//            .task {
//                await viewModel.fetchRecipeDetails(id: recipeID)
//                print(viewModel.recipe?.name ?? "❌ No recipe found")
//            }
//    }
//}


import SwiftUI
import SwiftData

struct RecipeDetailView: View {
    let recipeID: String
    @ObservedObject var savedVM: SavedRecipesViewModel
    
  
    @StateObject private var viewModel = RecipeDetailViewModel()

    @Environment(\.modelContext) private var context

    
    var body: some View {
        ZStack {
            addAppGradient()

            if viewModel.isLoading {
                ProgressView("Loading Recipe...")
                    .foregroundStyle(.white)

            } else if let recipe = viewModel.recipe {
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 24) {

                        // Header image
                        ZStack(alignment: .bottomLeading) {
                            AsyncImage(url: URL(string: recipe.imageUrl ?? "")) { image in
                                image
                                    .resizable()
                                    .scaledToFill()
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 300)
                                    .clipShape(RoundedRectangle(cornerRadius: 25))
                                    .shadow(radius: 10)
                            } placeholder: {
                                RoundedRectangle(cornerRadius: 25)
                                    .fill(.ultraThinMaterial)
                                    .frame(height: 300)
                                    .overlay(ProgressView().tint(.white))
                            }

                            LinearGradient(
                                colors: [.black.opacity(0.6), .clear],
                                startPoint: .bottom,
                                endPoint: .top
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 25))

                            VStack(alignment: .leading, spacing: 6) {
                                Text(recipe.name)
                                    .font(.title.bold())
                                    .foregroundStyle(.white)

                                Label("30 min", systemImage: "clock")
                                    .font(.subheadline)
                                    .foregroundStyle(.white.opacity(0.9))
                            }
                            .padding()
                        }
                        .padding(.horizontal)

                        // Instructions
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Instructions")
                                .font(.title3.bold())
                                .foregroundStyle(.white)

                            Text(recipe.instructions ?? "No Instruction")
                                .font(.body)
                                .foregroundStyle(.white.opacity(0.9))
                                .lineSpacing(6)
                        }
                        .padding()
                        .background(.ultraThinMaterial)
                        .clipShape(RoundedRectangle(cornerRadius: 25))
                        .padding(.horizontal)

                        Spacer(minLength: 40)
                    }
                    .padding(.top)
                }

            } else if let error = viewModel.errorMessage {
                Text(error)
                    .foregroundColor(.red)
                    .padding()

            } else {
                Text("No recipe found")
                    .foregroundStyle(.white)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                if let recipe = viewModel.recipe {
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
                            .font(.title2)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .task {
            await viewModel.fetchRecipeDetails(id: recipeID)
        }
    }
}
