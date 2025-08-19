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
                HomeView()
//                    .environmentObject(taskStore)
                    .tabItem {
                        Label("Tasks", systemImage: "list.bullet")
                    }
                StateView()
//                    .environmentObject(taskStore)
                    .tabItem {
                        Label("Stats", systemImage: "chart.bar")
                    }
                SettingView()
                    .tabItem {
                        Label("Settings", systemImage: "gear")
                    }
            }
        }
    }
}
