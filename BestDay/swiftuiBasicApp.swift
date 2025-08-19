//
//  swiftuiBasicApp.swift
//  swiftuiBasic
//
//  Created by Yin Bob on 2025/8/5.
//

import SwiftUI

@main
struct swiftuiBasicApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                TodayView()
//                    .environmentObject(taskStore)
                    .tabItem {
                        Label("感恩", systemImage: "heart.fill")
                    }
                DiaryListView()
//                    .environmentObject(taskStore)
                    .tabItem {
                        Label("編輯", systemImage: "pencil")
                    }
                EditView()
                    .tabItem {
                        Label("日記", systemImage: "book.pages.fill")
                    }
            }
        }
    }
}
