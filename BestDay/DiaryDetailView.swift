//
//  AddTaskView.swift
//  BestDay
//
//  Created by Yin Bob on 2025/8/21.
//

import SwiftUI

struct DiaryDetailView: View {
    @Environment(\.dismiss) var dismiss
    @Binding var tasks: [MyTask]
    let taskToEdit: MyTask?
    @State private var text: String = ""

    var body: some View {
        ZStack(alignment: .topLeading) {
            GeometryReader { geometry in
                PromptTextEditor(
                    text: $text,
                    prompt: taskToEdit == nil ? "你今天心情怎麼樣？☺️" : "修改你的心情記錄...✍️",
                    height: geometry.size.height
                )
            }
        }
        .onAppear {
            text = taskToEdit?.taskName ?? ""
        }
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(taskToEdit == nil ? "Save" : "完成") {
                    if let taskToEdit = taskToEdit {
                        // 編輯：找到並更新
                        if let index = tasks.firstIndex(where: { $0.id == taskToEdit.id }) {
                            tasks[index].taskName = text
                        }
                    } else {
                        // 新增
                        tasks.append(MyTask(taskName: text))
                    }
                    dismiss()
                }
            }
        }
    }
}



#Preview("新增模式") {
    NavigationStack {
        DiaryDetailView(
            tasks: .constant([]),
            taskToEdit: nil
        )
    }
}

#Preview("編輯模式") {
    NavigationStack {
        DiaryDetailView(
            tasks: .constant([
                MyTask(taskName: "今天天氣很好 ☀️"),
                MyTask(taskName: "完成了重要工作 💪")
            ]),
            taskToEdit: MyTask(taskName: "今天天氣很好 ☀️")
        )
    }
}
