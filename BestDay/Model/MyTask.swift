//
//  MyTask.swift
//  BestDay
//
//  Created by Yin Bob on 2025/9/3.
//

import Foundation

struct MyTask: Identifiable {
    let id = UUID()
    var taskName: String
    var heartRating: Int = 0  // 新增：心情評分
    var createdDate: Date = Date()  // 可選：創建日期
    var imageUrl: String? = nil // 新增這行
}
