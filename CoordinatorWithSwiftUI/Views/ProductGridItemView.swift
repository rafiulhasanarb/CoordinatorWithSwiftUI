//
//  ProductGridItemView.swift
//  CoordinatorWithSwiftUI
//
//  Created by Rafiul Hasan on 1/9/26.
//

import SwiftUI

struct ProductGridItemView: View {
    
    let product: Product
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Product Image
            AsyncImage(url: URL(string: product.thumbnail)) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                ZStack {
                    Rectangle()
                        .fill(Color.gray.opacity(0.2))
                    ProgressView()
                }
            }
            .frame(height: 150)
            .clipped()
            .cornerRadius(10)
            
            // Product Details
            VStack(alignment: .leading, spacing: 4) {
                Text(product.title)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                    .foregroundColor(.primary)
                
                HStack {
                    Text(product.category)
                        .font(.caption2)
                        .foregroundColor(.secondary)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(4)
                    
                    Spacer()
                    
                    // Rating
                    HStack(spacing: 2) {
                        Image(systemName: "star.fill")
                            .font(.caption2)
                            .foregroundColor(.yellow)
                        Text("\(product.rating, specifier: "%.1f")")
                            .font(.caption2)
                            .foregroundColor(.secondary)
                    }
                }
                
                // Prices
                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: 4) {
                        Text("$\(product.discountedPrice, specifier: "%.2f")")
                            .font(.headline)
                            .foregroundColor(.green)
                        
                        Text("$\(product.price, specifier: "%.2f")")
                            .font(.caption)
                            .strikethrough()
                            .foregroundColor(.gray)
                        
                        Spacer()
                        
                        // Discount badge
                        if product.discountPercentage > 0 {
                            Text("\(Int(product.discountPercentage))% OFF")
                                .font(.caption2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .padding(.horizontal, 6)
                                .padding(.vertical, 2)
                                .background(Color.red)
                                .cornerRadius(4)
                        }
                    }
                    
                    // Stock information
                    Text("Stock: \(product.stock)")
                        .font(.caption)
                        .foregroundColor(product.stock > 10 ? .green : .orange)
                }
            }
            .padding(.horizontal, 8)
            .padding(.bottom, 8)
        }
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(
            color: Color.black.opacity(0.1),
            radius: 4,
            x: 0,
            y: 2
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.gray.opacity(0.2), lineWidth: 1)
        )
    }
}

#Preview {
    ProductGridItemView(product: Product(id: 1, title: "", description: "", price: 12.36, discountPercentage: 36.25, rating: 2.5, stock: 25, brand: "", category: "", thumbnail: "", images: [""]))
}
