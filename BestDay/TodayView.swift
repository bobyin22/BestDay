//
//  ContentView.swift
//  swiftuiBasic
//
//  Created by Yin Bob on 2025/8/15.
//

import SwiftUI

struct MyTask: Identifiable {
    let id = UUID()
    var taskName: String
}

struct TodayView: View {
    @State var tasks: [MyTask] = []

    var body: some View {
        NavigationStack {
            VStack {
                List {
                    Section(header: Text("項目")) {
                        ForEach(tasks) { task in
                            NavigationLink {
                                DiaryDetailView(tasks: $tasks, taskToEdit: task)
                            } label: {
                                Text(task.taskName)
                            }
                        }
                        .onDelete(perform: delete)
                    }
                }
            }
            .navigationTitle("Home")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink {
                        DiaryDetailView(tasks: $tasks, taskToEdit: nil)
                    } label: {
                        Image(systemName: "plus")
                            .font(.title)
                            .foregroundColor(.blue)
                    }
                }
            }
        }
    }

    func delete(at offsets: IndexSet) {
        tasks.remove(atOffsets: offsets)
    }
}


#Preview {
    TodayView()
}
