//
//  AddTaskView.swift
//  BestDay
//
//  Created by Yin Bob on 2025/8/21.
//

import SwiftUI
import Combine

struct DiaryDetailView: View {
    @Environment(\.dismiss) var dismiss
    @Binding var tasks: [MyTask]
    let taskToEdit: MyTask?
    @State private var text: String = ""
    @State private var heartRating: Int = 0
    @FocusState private var isTextEditorFocused: Bool   // 新增


    // Combine 狀態
    @State private var imageUrl: String? = nil
    @State private var isLoading = false
    @State private var errorMessage: String? = nil
    @State private var cancellable: AnyCancellable?
    @State private var image: UIImage? = nil


    var body: some View {
        VStack(spacing: 0) {
            HeartRatingView(rating: $heartRating)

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
                    .focused($isTextEditorFocused) // 新增
                }
            }

            // 加在這裡
            if isLoading {
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle(tint: .blue))
                    .scaleEffect(2.0)
                    .padding()
            }

            if let image = image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 200)
                    .padding()
            }

            if image != nil {
                Button("完成") {
                    // 更新 text 和 heartRating
                    if let taskToEdit = taskToEdit {
                        // 編輯模式
                        if let index = tasks.firstIndex(where: { $0.id == taskToEdit.id }) {
                            tasks[index].taskName = text
                            tasks[index].heartRating = heartRating
                        }
                    } else {
                        // 新增模式，更新剛 append 的最後一個
                        if let lastIndex = tasks.indices.last {
                            tasks[lastIndex].taskName = text
                            tasks[lastIndex].heartRating = heartRating
                        }
                    }
                    dismiss()
                }
                .padding()
            }
        }
        .onAppear {
            text = taskToEdit?.taskName ?? ""
            heartRating = taskToEdit?.heartRating ?? 0
            // 新增：同步圖片網址與載入圖片
            if let urlStr = taskToEdit?.imageUrl, let url = URL(string: urlStr) {
                DispatchQueue.global().async {
                    if let data = try? Data(contentsOf: url), let uiImage = UIImage(data: data) {
                        DispatchQueue.main.async {
                            self.image = uiImage
                        }
                    }
                }
            } else {
                image = nil
            }
        }
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("幫你生成照片") {
                    isTextEditorFocused = false // 新增：收起鍵盤

                    // 點擊row進入
                    if let taskToEdit = taskToEdit {
                        // 編輯：找到並更新
                        if let index = tasks.firstIndex(where: { $0.id == taskToEdit.id }) {
                            tasks[index].taskName = text
                            tasks[index].heartRating = heartRating
                            txtToImg_GoogleCustomSearch(prompt: text)
                        }
                    } else {
                        // 第一次建立日記
                        tasks.append(MyTask(taskName: text, heartRating: heartRating))
                        txtToImg_GoogleCustomSearch(prompt: text)
                    }
                }
            }
        }
    }

    func txtToImg_GoogleCustomSearch(prompt: String) {
        guard let path = Bundle.main.path(forResource: "APIKey", ofType: "plist"),
              let plist = NSDictionary(contentsOfFile: path),
              let apiKey = plist["apiKey"] as? String else {
            errorMessage = "API Key 未設定"
            return
        }

        let baseUrl = "https://www.googleapis.com/customsearch/v1?cx=a2eb910e5d1bd4fd1&key=\(apiKey)&q="
        let urlString = "\(baseUrl)\(prompt)"
        guard let url = URL(string: urlString) else { return }

        isLoading = true
        errorMessage = nil
        imageUrl = nil
        image = nil

        cancellable = URLSession.shared.dataTaskPublisher(for: url)
            .map(\.data)
            .decode(type: GoogleSearchEngine.self, decoder: JSONDecoder())
            .map { engine -> String? in
                // 搜尋所有 items，找到第一個有 cseImage 且 src 不為 nil 的網址
                guard let items = engine.items else { return nil }
                for item in items {
                    if let src = item.pagemap?.cse_image?.first?.src,
                        let imgUrl = URL(string: src),
                        let imgData = try? Data(contentsOf: imgUrl), UIImage(data: imgData) != nil {
                        return src
                    }
                }
                return nil
            }
            .replaceError(with: nil)
            .receive(on: DispatchQueue.main)
            .sink { imageUrl in
                self.isLoading = false
                if let imageUrl = imageUrl, let url = URL(string: imageUrl) {
                    self.imageUrl = imageUrl
                    // 下載圖片並確認 UIImage 可用
                    DispatchQueue.global().async {
                        if let data = try? Data(contentsOf: url), let uiImage = UIImage(data: data) {
                            DispatchQueue.main.async {
                                self.image = uiImage
                                // 更新 tasks
                                if let taskToEdit = self.taskToEdit {
                                    if let index = self.tasks.firstIndex(where: { $0.id == taskToEdit.id }) {
                                        self.tasks[index].imageUrl = imageUrl
                                    }
                                } else {
                                    // 新增模式，更新剛 append 的最後一個
                                    if let lastIndex = self.tasks.indices.last {
                                        self.tasks[lastIndex].imageUrl = imageUrl
                                    }
                                }
                            }
                        } else {
                            DispatchQueue.main.async {
                                self.errorMessage = "找不到可用圖片"
                            }
                        }
                    }
                } else {
                    self.errorMessage = "找不到可用圖片"
                }
            }
    }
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
