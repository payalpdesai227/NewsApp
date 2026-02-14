//
//  NewsDetailViewModel.swift
//  NewsApp
//

import Foundation
import Combine

@MainActor
final class NewsDetailViewModel: ObservableObject {
   // var objectWillChange: ObservableObjectPublisher
    
    let article: NewsArticle

    init(article: NewsArticle) {
        self.article = article
    }

    var formattedDate: String? {
        guard let dateString = article.date else { return nil }
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        if let date = formatter.date(from: dateString) {
            let display = DateFormatter()
            display.dateStyle = .medium
            display.timeStyle = .short
            return display.string(from: date)
        }
        formatter.formatOptions = [.withInternetDateTime]
        guard let date = formatter.date(from: dateString) else { return nil }
        let display = DateFormatter()
        display.dateStyle = .medium
        display.timeStyle = .short
        return display.string(from: date)
    }
}
