//
//  NewsRowView.swift
//  NewsApp
//

import SwiftUI
import SDWebImageSwiftUI


struct NewsRowView: View {
    let article: NewsArticle

    private var imageURL: URL? {
        (article.thumbnail ?? article.image).flatMap { URL(string: $0) }
    }

    private var descriptionPreview: String {
        let desc = article.description ?? ""
        let maxLength = 120
        if desc.count <= maxLength { return desc }
        return String(desc.prefix(maxLength)).trimmingCharacters(in: .whitespaces) + "..."
    }

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            imageView
            VStack(alignment: .leading, spacing: 6) {
                Text(article.title)
                    .font(.headline)
                    .lineLimit(2)
                    .foregroundStyle(.primary)
                Text(descriptionPreview)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(3)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.vertical, 8)
    }

    @ViewBuilder
    private var imageView: some View {
        if let url = imageURL {
            
            WebImage(url: url)
                       .resizable() // Makes the image resizable
                       .indicator(.activity) // Shows a loading indicator
                       .aspectRatio(contentMode: .fit) // Fits the image within its frame
                       .frame(width: 80, height: 80) // Sets a fixed frame size
                       .clipShape(RoundedRectangle(cornerRadius: 8))
//            AsyncImage(url: url) { phase in
//                switch phase {
//                case .success(let image):
//                    image
//                        .resizable()
//                        .aspectRatio(contentMode: .fill)
//                case .failure:
//                    Image(systemName: "photo")
//                        .resizable()
//                        .aspectRatio(contentMode: .fit)
//                        .foregroundStyle(.secondary)
//                case .empty:
//                    ProgressView()
//                @unknown default:
//                    EmptyView()
//                }
//            }
//            .frame(width: 80, height: 80)
//            .clipShape(RoundedRectangle(cornerRadius: 8))
        } else {
            RoundedRectangle(cornerRadius: 8)
                .fill(Color.gray.opacity(0.3))
                .frame(width: 80, height: 80)
                .overlay {
                    Image(systemName: "photo")
                        .foregroundStyle(.secondary)
                }
        }
    }
}

#Preview {
    List {
        NewsRowView(article: NewsArticle(
            id: "1",
            thumbnail: "https://media.guim.co.uk/example/500.jpg",
            title: "Sample headline for the news article",
            url: "https://example.com",
            words: "100",
            section: "World",
            date: "2026-02-14T03:58:30Z",
            image: nil,
            author: "Author",
            description: "A short description of the article that might be a few lines long for the list row.",
            text: nil
        ))
    }
}
