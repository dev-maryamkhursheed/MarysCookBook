//
//  HomeView.swift
//  MarysCookBook
//
//  Created by Maryam Khursheed on 2025-10-26.
//
import SwiftUI
import SwiftData
import Foundation

struct HomeView: View {
    @ObservedObject var savedVM: SavedRecipesViewModel
    @Environment(\.modelContext) private var context
    var body: some View {
        NavigationStack {
            ZStack {
                addAppGradient()

                ScrollView {
                    VStack(spacing: 20) {
                        TopBarView()

                        TopButtonsView(
                            filterList: [],
                            filterListType: "c",
                            savedVM: savedVM
                        )
                        HomeRecipeCardView(savedVM: savedVM)
                    }
                }
                .padding(20)
            }
        }
        .onAppear {
            savedVM.load(context: context)
        }
    }
}

