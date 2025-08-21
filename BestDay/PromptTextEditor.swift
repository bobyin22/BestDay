//
//  PromptTextEditor.swift
//  BestDay
//
//  Created by Yin Bob on 2025/8/21.
//

import SwiftUI

struct PromptTextEditor: View {
    @Binding var text: String
    let prompt: String
    let height: CGFloat

    var body: some View {
        ZStack(alignment: .topLeading) {
            TextEditor(text: $text)
                .frame(height: height)
                .padding(4)
                .background(Color(.systemGray6))
                .cornerRadius(8)

            if text.isEmpty {
                Text(prompt)
                    .foregroundColor(.gray)
                    .padding(.top, 12)
                    .padding(.leading, 8)
                    .allowsHitTesting(false)
            }
        }
    }
}

#Preview {
    GeometryReader { geometry in
        PromptTextEditor(
            text: .constant(""),
            prompt: "你今天心情的麼樣？☺️",
            height: geometry.size.height
        )
    }
}
