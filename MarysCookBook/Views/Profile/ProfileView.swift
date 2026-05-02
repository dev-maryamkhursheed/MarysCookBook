//
//  ProfileView.swift
//  MarysCookBook
//
//  Created by Maryam Khursheed on 2025-10-26.
//
//
//struct ProfileView: View {
//    var body: some View {
//        NavigationStack {
//            VStack {
//                Text("Profile")
//                    .font(.largeTitle)
//                    .foregroundStyle(.white)
//            }
//            .navigationTitle("Profile")
//        }
//    }
//}
//

import SwiftUI

struct ProfileView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 30) {

                // Profile Image
                ZStack {
                    Circle()
                        .fill(.ultraThinMaterial)
                        .frame(width: 140, height: 140)
                        .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 8)

                    Image(systemName: "person.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.white.opacity(0.9))
                }
                .padding(.top, 40)

                // Name + Email
                VStack(spacing: 6) {
                    Text("Maryam")
                        .font(.title)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)

                    Text("maryam@example.com")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.7))
                }

                // Frosted Info Cards
                VStack(spacing: 20) {
                    profileCard(icon: "bookmark.fill", title: "Saved Recipes", subtitle: "View your saved meals")
                    profileCard(icon: "gearshape.fill", title: "Settings", subtitle: "App preferences")
                    profileCard(icon: "info.circle.fill", title: "About", subtitle: "Version 1.0")
                }
                .padding(.horizontal)

                Spacer()
            }
            .background(addAppGradient())
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.large)
        }
    }

    // MARK: - Reusable Card
    private func profileCard(icon: String, title: String, subtitle: String) -> some View {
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
                Image(systemName: icon)
                    .font(.system(size: 28))
                    .foregroundColor(.white)

                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.headline)
                        .foregroundColor(.white)

                    Text(subtitle)
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.7))
                }

                Spacer()
            }
            .padding(20)
        }
        .frame(height: 90)
    }
}
