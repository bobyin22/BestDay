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
        VStack(spacing: 0) {
            dateFeelingHeader

            // 日期區域
            dateHeader
                .padding(.horizontal)
                .padding(.top, 8)

            ZStack(alignment: .topLeading) {
                GeometryReader { geometry in
                    PromptTextEditor(
                        text: $text,
                        prompt: taskToEdit == nil ? "你今天心情怎麼樣？☺️" : "修改你的心情記錄...✍️",
                        height: geometry.size.height
                    )
                }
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

private var dateFeelingHeader: some View {
    HStack {
        Image(systemName: "calendar")
            .padding(.top, 8)
            .padding(.leading, 13)
            .font(.title)
        Spacer()
        HStack {
            Image(systemName: "heart")
                .foregroundColor(.blue)
                .font(.title2)
            Image(systemName: "heart")
                .foregroundColor(.blue)
                .font(.title2)
            Image(systemName: "heart")
                .foregroundColor(.blue)
                .font(.title2)
            Image(systemName: "heart")
                .foregroundColor(.blue)
                .font(.title2)
            Image(systemName: "heart")
                .foregroundColor(.blue)
                .font(.title2)
        }
        Spacer()
    }
    .padding(.top, 24)        // 上方增加更多空間
    .padding(.leading, 28)    // 左側增加更多空間
    .padding(.trailing, 28)   // 右側對稱
    .padding(.bottom, 20)     // 下方適中空間
}

// 日期顯示元件
private var dateHeader: some View {
    VStack(alignment: .leading, spacing: 4) {
        Text(todayDateString)
            .font(.title2)
            .fontWeight(.semibold)
    }
    .frame(maxWidth: .infinity, alignment: .leading)
    .padding(.bottom, 8)
}

// 計算今天日期的字串
private var todayDateString: String {
    let formatter = DateFormatter()
    formatter.dateFormat = "yyyy年 M月 d 日"
    formatter.locale = Locale(identifier: "zh_TW")
    return formatter.string(from: Date())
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
