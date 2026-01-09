//
//  ProductSearchService.swift
//  CoordinatorWithSwiftUI
//
//  Created by Rafiul Hasan on 1/9/26.
//

import Foundation

class ProductSearchService {
    
    private var productIndex: [Int: String] = [:]
    
    func indexProducts(_ products: [Product]) {
        productIndex.removeAll()
        for product in products {
            productIndex[product.id] = product.title.lowercased()
        }
    }
    
    func search(in products: [Product], query: String) -> [Product] {
        if query.isEmpty { return products }
        
        let lowercasedQuery = query.lowercased()
        return products.filter { product in
            guard let title = productIndex[product.id] else { return false }
            return title.contains(lowercasedQuery)
        }
    }
}
