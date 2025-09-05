//
//  GoogleSearchEngine.swift
//  BestDay
//
//  Created by Yin Bob on 2025/9/3.
//

import Foundation

struct GoogleSearchEngine: Codable {
    let kind: String?
    let items: [CSEItem]?
}

// MARK: - items
struct CSEItem: Codable {
    let kind: String?
    let title: String?
    let htmlTitle: String?
    let link: String?
    let displayLink: String?
    let snippet: String?
    let htmlSnippet: String?
    let formattedUrl: String?
    let htmlFormattedUrl: String?
    let pagemap: CSEPageMap?
}

// PageMap 結構：官方欄位很多且不固定，這裡抓常見幾個；其餘用字典保底
struct CSEPageMap: Codable {
    let cse_image: [CSEImageRef]?
}

struct CSEImageRef: Codable {
    let src: String?
}
