//
//  T.swift
//  MarysCookBook
//
//  Created by Maryam Khursheed on 2025-10-27.
//

import SwiftUI


struct TopBarView: View {
    var body: some View {
        HStack(spacing: 12) {

            Image(AppStrings.ImageNames.appLogo)
                .resizable()
                .scaledToFit()
                .frame(width: 55, height: 55)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .shadow(color: .black.opacity(0.25), radius: 6, x: 0, y: 4)

            Text(AppStrings.HomeLabels.topText)
                .font(.system(size: 20, weight: .semibold, design: .rounded))
                .foregroundStyle(.white.opacity(0.9))
                .lineLimit(3)
                .minimumScaleFactor(0.7)

            Spacer()
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(.ultraThinMaterial)
                .overlay(
                    LinearGradient(
                        colors: [.orange.opacity(0.25), .pink.opacity(0.25)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                )
        )
        .shadow(color: .black.opacity(0.25), radius: 10, x: 0, y: 6)
        .padding(.horizontal)
    }
}
