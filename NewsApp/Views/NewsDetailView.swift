//
//  NewsDetailView.swift
//  NewsApp
//

import SwiftUI
import SDWebImageSwiftUI

struct NewsDetailView: View {
    @ObservedObject var viewModel: NewsDetailViewModel

    private var imageURL: URL? {
        (viewModel.article.image ?? viewModel.article.thumbnail).flatMap { URL(string: $0) }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                if let url = imageURL {
                    WebImage(url: url)
                               .resizable() // Makes the image resizable
                               .indicator(.activity) // Shows a loading indicator
                               .aspectRatio(contentMode: .fill) // Fits the image within its frame
                               .frame(maxWidth:.infinity) // Sets a fixed frame size
                               .frame(height: 220)
                               .clipped()
                    
//                    AsyncImage(url: url) { phase in
//                        switch phase {
//                        case .success(let image):
//                            image
//                                .resizable()
//                                .aspectRatio(contentMode: .fill)
//                        case .failure:
//                            Image(systemName: "photo")
//                                .resizable()
//                                .aspectRatio(contentMode: .fit)
//                                .frame(height: 200)
//                                .foregroundStyle(.secondary)
//                        case .empty:
//                            ProgressView()
//                                .frame(height: 200)
//                                .frame(maxWidth: .infinity)
//                        @unknown default:
//                            EmptyView()
//                        }
//                    }
//                    .frame(maxWidth: .infinity)
//                    .frame(height: 220)
//                    .clipped()
                }

                VStack(alignment: .leading, spacing: 8) {
                    if let section = viewModel.article.section {
                        Text(section)
                            .font(.caption)
                            .fontWeight(.semibold)
                            .foregroundStyle(.secondary)
                            .textCase(.uppercase)
                    }

                    Text(viewModel.article.title)
                        .font(.title2)
                        .fontWeight(.bold)

                    if let date = viewModel.formattedDate {
                        Text(date)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }

                    if let author = viewModel.article.author {
                        Text("By \(author)")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }

                    if let description = viewModel.article.description {
                        Text(description)
                            .font(.body)
                            .padding(.top, 4)
                    }

                    if let text = viewModel.article.text, !text.isEmpty {
                        Text(text)
                            .font(.body)
                            .padding(.top, 8)
                    }
                }
                .padding(.horizontal)
            }
            .padding(.bottom, 24)
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        NewsDetailView(viewModel: NewsDetailViewModel(article: NewsArticle(
            id: "1",
            thumbnail: nil,
            title: "Sample headline for the news article",
            url: "https://example.com",
            words: "100",
            section: "World news",
            date: "2026-02-14T03:58:30Z",
            image: nil,
            author: "Jane Doe",
            description: "A short description of the article.",
            text: "Full article text goes here."
        )))
    }
}
