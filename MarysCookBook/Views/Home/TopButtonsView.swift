//
//  TopButtonsView.swift
//  MarysCookBook
//
//  Created by Maryam Khursheed on 2025-10-27.
//
import SwiftUI

struct TopButtonsView: View {
    
    let filterList: [String]
    let filterListType : String
    @ObservedObject var savedVM: SavedRecipesViewModel
    
    @StateObject private var viewModel = TopButtonViewModel()
    
    var body: some View {
        HStack {
            CreateButtonForTopBar(label: AppStrings.HomeLabels.categoryButtonLabel, image: AppStrings.ImageNames.categoryButtonImage, savedVM: savedVM)
            CreateButtonForTopBar(label: AppStrings.HomeLabels.originButtonLabel, image: AppStrings.ImageNames.originButtonImage, savedVM: savedVM)
            CreateButtonForTopBar(label: AppStrings.HomeLabels.ingredientButtonLabel, image: AppStrings.ImageNames.ingredientButtonImage, savedVM: savedVM)
            
        }
    }
}
func CreateButtonForTopBar(
    label: String,
    image: String,
    savedVM: SavedRecipesViewModel
) -> some View {
    NavigationLink(destination: destinationView(for: label, savedVM: savedVM)) {
        HStack {
            Image(image)
                .resizable()
                .scaledToFit()
                .frame(width: 25, height: 25)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .colorInvert()

            Text(label)
                .font(.body)
                .fixedSize()
                .foregroundColor(.white)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 25)
                .fill(.ultraThinMaterial)
                .overlay(
                    LinearGradient(
                        colors: [.orange.opacity(0.25), .pink.opacity(0.25)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 25))
                )
        )
        .shadow(color: .black.opacity(0.3), radius: 8, x: 0, y: 6)
    }
}


private func destinationView(for label: String, savedVM: SavedRecipesViewModel) -> some View {
    switch label {
    case "Ingredient":
        return AnyView(FilterListView(type: "i", savedVM: savedVM))
    case "Origin":
        return AnyView(FilterListView(type: "a", savedVM: savedVM))
    default:
        return AnyView(FilterListView(type: "c", savedVM: savedVM))
    }
}
