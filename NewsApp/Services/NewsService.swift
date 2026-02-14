//
//  NewsService.swift
//  NewsApp
//

import Foundation

enum NewsServiceError: Error, Sendable {
    case invalidURL
    case invalidResponse
    case decodingError(Error)
}

protocol NewsServiceProtocol: Sendable {
    func fetchNews() async throws -> [NewsArticle]
}

final class NewsService: NewsServiceProtocol, Sendable {
    private let urlString = "https://hws.dev/news"
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func fetchNews() async throws -> [NewsArticle] {
        guard let url = URL(string: urlString) else {
            throw NewsServiceError.invalidURL
        }

        let (data, response) = try await session.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw NewsServiceError.invalidResponse
        }

        do {
            let decoder = JSONDecoder()
            return try decoder.decode([NewsArticle].self, from: data)
        } catch {
            throw NewsServiceError.decodingError(error)
        }
    }
}
