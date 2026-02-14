//
//  NewsListView.swift
//  NewsApp
//

import SwiftUI

struct NewsListView: View {
    @StateObject private var viewModel = NewsListViewModel()
    @State private var selectedArticle: NewsArticle?

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading {
                    ProgressView("Loading news...")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if let error = viewModel.errorMessage {
                    ContentUnavailableView {
                        Label("Failed to load", systemImage: "exclamationmark.triangle")
                    } description: {
                        Text(error)
                    } actions: {
                        Button("Retry") {
                            Task { await viewModel.loadNews() }
                        }
                    }
                } else {
                    List(viewModel.articles) { article in
                        Button {
                            selectedArticle = article
                        } label: {
                            NewsRowView(article: article)
                        }
                        .buttonStyle(.plain)
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("News")
            .navigationDestination(item: $selectedArticle) { article in
                NewsDetailView(viewModel: NewsDetailViewModel(article: article))
            }
            .task {
                await viewModel.loadNews()
            }
            .refreshable {
                await viewModel.loadNews()
            }
        }
    }
}

#Preview {
    NewsListView()
}
