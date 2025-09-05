//
//  ContentView.swift
//  swiftuiBasic
//
//  Created by Yin Bob on 2025/8/15.
//

import SwiftUI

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
                                    if let imageUrl = task.imageUrl, let url = URL(string: imageUrl) {
                                        AsyncImage(url: url) { phase in
                                            switch phase {
                                            case .empty:
                                                ProgressView()
                                                    .frame(width: 55, height: 55)
                                            case .success(let image):
                                                image
                                                    .resizable()
                                                    .scaledToFit()
                                                    .frame(width: 55, height: 55)
                                            case .failure:
                                                Image(systemName: "photo")
                                                    .resizable()
                                                    .scaledToFit()
                                                    .frame(width: 55, height: 55)
                                                    .foregroundColor(.gray)
                                            @unknown default:
                                                EmptyView()
                                            }
                                        }
                                    } else {
                                        Image(systemName: "photo")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 55, height: 55)
                                            .foregroundColor(.gray)
                                    }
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
