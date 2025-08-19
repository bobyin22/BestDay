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
                            Text(task.taskName)
                        }
                        .onDelete(perform: delete)
                    }
                }
            }
            .navigationTitle("Home")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink(destination: AddTaskView(tasks: $tasks)) {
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

struct AddTaskView: View {
    @Environment(\.dismiss) var dismiss
    @Binding var tasks: [MyTask]
    @State private var name: String = ""

    var body: some View {
        ZStack(alignment: .topLeading) {
            GeometryReader { geometry in
                PromptTextEditor(
                    text: $name,
                    prompt: "你今天心情的麼樣？☺️",
                    height: geometry.size.height
                )
            }
        }
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Save") {
                    tasks.append(MyTask(taskName: name))
                    dismiss()
                }
            }
        }
    }
}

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
    TodayView()
}
