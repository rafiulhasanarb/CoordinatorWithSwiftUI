//
//  ProductDetailView.swift
//  CoordinatorWithSwiftUI
//
//  Created by Rafiul Hasan on 1/9/26.
//

import SwiftUI

struct ProductDetailView: View {
    let product: Product
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // Image Carousel
                TabView {
                    ForEach(product.images, id: \.self) { imageUrl in
                        AsyncImage(url: URL(string: imageUrl)) { image in
                            image
                                .resizable()
                                .scaledToFit()
                        } placeholder: {
                            ProgressView()
                        }
                    }
                }
                .frame(height: 300)
                .tabViewStyle(PageTabViewStyle())
                
                VStack(alignment: .leading, spacing: 12) {
                    Text(product.title)
                        .font(.largeTitle.bold())
                    
                    Text(product.brand ?? "No Brand")
                        .font(.title3)
                        .foregroundColor(.secondary)
                    
                    HStack {
                        RatingView(rating: product.rating)
                        Spacer()
                        Text("Stock: \(product.stock)")
                            .font(.subheadline)
                            .foregroundColor(product.stock > 0 ? .green : .red)
                    }
                    
                    Text(product.description)
                        .font(.body)
                        .foregroundColor(.primary)
                    
                    HStack {
                        VStack(alignment: .leading) {
                            Text("Price")
                                .font(.caption)
                                .foregroundColor(.secondary)
                            Text("$\(product.price, specifier: "%.2f")")
                                .font(.title2.bold())
                        }
                        
                        Spacer()
                        
                        VStack(alignment: .trailing) {
                            Text("Discounted Price")
                                .font(.caption)
                                .foregroundColor(.secondary)
                            Text("$\(product.discountedPrice, specifier: "%.2f")")
                                .font(.title2.bold())
                                .foregroundColor(.green)
                        }
                    }
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
                .padding()
            }
        }
        .navigationTitle("Product Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Rating View Component
struct RatingView: View {
    let rating: Double
    
    var body: some View {
        HStack(spacing: 2) {
            ForEach(0..<5) { index in
                Image(systemName: index < Int(rating) ? "star.fill" : "star")
                    .foregroundColor(.yellow)
                    .font(.caption)
            }
            Text("(\(rating, specifier: "%.1f"))")
                .font(.caption)
                .foregroundColor(.secondary)
        }
    }
}
