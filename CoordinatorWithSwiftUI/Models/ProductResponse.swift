//
//  ProductResponse.swift
//  CoordinatorWithSwiftUI
//
//  Created by Rafiul Hasan on 1/9/26.
//

import Foundation

// MARK: - Product List Response
struct ProductResponse: Codable {
    let products: [Product]
    let total: Int
    let skip: Int
    let limit: Int
}

// MARK: - Product Model
struct Product: Codable, Identifiable, Equatable, Hashable {
    let id: Int
    let title: String
    let description: String
    let price: Double
    let discountPercentage: Double
    let rating: Double
    let stock: Int
    let brand: String?
    let category: String
    let thumbnail: String
    let images: [String]
    
    // Computed property for discounted price
    var discountedPrice: Double {
        price - (price * discountPercentage / 100)
    }
}
