//
//  HeartRatingView.swift
//  BestDay
//
//  Created by Yin Bob on 2025/9/3.
//

import SwiftUI

struct HeartRatingView: View {
    @Binding var rating: Int

        var body: some View {
            HStack(spacing: 2) {
                ForEach(1...5, id: \.self) { index in
                    Button(action: {
                        rating = index
                    }) {
                        Image(systemName: index <= rating ? "heart.fill" : "heart")
                            .foregroundColor(index <= rating ? .blue : .gray)
                            .font(.title2)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
}
