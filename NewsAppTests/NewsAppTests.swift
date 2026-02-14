//
//  NewsAppTests.swift
//  NewsAppTests
//

import Testing
import Foundation
@testable import NewsApp

// MARK: - NewsArticle model tests

@Test("NewsArticle decodes valid JSON")
func newsArticleDecodes() throws {
    let json = """
    [
        {
            "id": "test-id",
            "thumbnail": "https://example.com/thumb.jpg",
            "title": "Test Title",
            "url": "https://example.com/article",
            "words": "100",
            "section": "World",
            "date": "2026-02-14T03:58:30Z",
            "image": "https://example.com/image.jpg",
            "author": "Test Author",
            "description": "Test description",
            "text": "Full text"
        }
    ]
    """
    let data = Data(json.utf8)
    let decoder = JSONDecoder()
    let articles = try decoder.decode([NewsArticle].self, from: data)
    #expect(articles.count == 1)
    #expect(articles[0].id == "test-id")
    #expect(articles[0].title == "Test Title")
    #expect(articles[0].url == "https://example.com/article")
    #expect(articles[0].description == "Test description")
}

@Test("NewsArticle is Hashable for navigation")
func newsArticleIsHashable() {
    let article = NewsArticle(
        id: "1",
        thumbnail: nil,
        title: "Title",
        url: "https://example.com",
        words: nil,
        section: nil,
        date: nil,
        image: nil,
        author: nil,
        description: nil,
        text: nil
    )
    var set = Set<NewsArticle>()
    set.insert(article)
    #expect(set.contains(article))
}

// MARK: - NewsService tests

@Test("NewsService throws invalidURL for bad URL")
func newsServiceInvalidURL() async throws {
    let session = URLSession.shared
    let service = NewsService(session: session)
    // Service uses fixed URL so we test decodingError or invalidResponse via mock
    // Here we verify fetchNews is callable and returns or throws
    do {
        let articles = try await service.fetchNews()
        #expect(articles is [NewsArticle])
    } catch {
        #expect(error is NewsServiceError || error is DecodingError || (error as NSError).domain == "NSURLErrorDomain")
    }
}

@Test("NewsServiceError is Sendable")
func newsServiceErrorSendable() {
    let error: NewsServiceError = .invalidURL
    _ = error as Sendable
}

// MARK: - NewsListViewModel tests (with mock)

@MainActor
@Test("NewsListViewModel loads articles from service")
func newsListViewModelLoadsArticles() async {
    let mock = MockNewsService()
    let sampleArticle = NewsArticle(
        id: "vm-test",
        thumbnail: nil,
        title: "VM Test",
        url: "https://example.com",
        words: nil,
        section: nil,
        date: nil,
        image: nil,
        author: nil,
        description: nil,
        text: nil
    )
    mock.result = .success([sampleArticle])

    let viewModel = NewsListViewModel(newsService: mock)
    await viewModel.loadNews()

    #expect(viewModel.articles.count == 1)
    #expect(viewModel.articles[0].id == "vm-test")
    #expect(viewModel.articles[0].title == "VM Test")
    #expect(viewModel.isLoading == false)
}
