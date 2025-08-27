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
    var heartRating: Int = 0  // 新增：心情評分
    var createdDate: Date = Date()  // 可選：創建日期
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
                                HStack {
                                    Image(systemName: "photo")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 55, height: 55)
                                    VStack(alignment: .leading) {
                                        Text(task.taskName)
                                        HeartRatingView(rating: .constant(task.heartRating))
                                    }
                                    VStack {
                                        Text("27")
                                        Text("星期三")
                                    }
                                }

                            }
                            .frame(height: 80)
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
