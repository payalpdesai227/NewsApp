//
//  NewsListViewModel.swift
//  NewsApp
//

import Foundation
import Combine

@MainActor
final class NewsListViewModel: ObservableObject {
    @Published private(set) var articles: [NewsArticle] = []
    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?

    private let newsService: NewsServiceProtocol

    init(newsService: NewsServiceProtocol = NewsService()) {
        self.newsService = newsService
    }

    func loadNews
    () async {
        isLoading = true
        errorMessage = nil

        do {
            articles = try await newsService.fetchNews()
        } catch {
            errorMessage = error.localizedDescription
            articles = []
        }

        isLoading = false
    }
}
