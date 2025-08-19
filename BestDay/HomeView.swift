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

struct HomeView: View {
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
        VStack {
            TextField("Enter task name", text: $name)
                .padding()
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


#Preview {
    HomeView()
}
