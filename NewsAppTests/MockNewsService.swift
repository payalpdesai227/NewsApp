//
//  MockNewsService.swift
//  NewsAppTests
//

import Foundation
@testable import NewsApp

final class MockNewsService: NewsServiceProtocol, Sendable {
    var result: Result<[NewsArticle], Error> = .success([])

    func fetchNews() async throws -> [NewsArticle] {
        switch result {
        case .success(let articles):
            return articles
        case .failure(let error):
            throw error
        }
    }
}
