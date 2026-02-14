//
//  NewsArticle.swift
//  NewsApp
//

import Foundation

struct NewsArticle: Identifiable, Codable, Sendable, Hashable {
    let id: String
    let thumbnail: String?
    let title: String
    let url: String
    let words: String?
    let section: String?
    let date: String?
    let image: String?
    let author: String?
    let description: String?
    let text: String?

    enum CodingKeys: String, CodingKey {
        case id, thumbnail, title, url, words, section, date, image, author, description, text
    }
}
