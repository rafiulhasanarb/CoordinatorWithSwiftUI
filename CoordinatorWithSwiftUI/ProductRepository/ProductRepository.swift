//
//  ProductRepository.swift
//  CoordinatorWithSwiftUI
//
//  Created by Rafiul Hasan on 1/9/26.
//

import Foundation

protocol ProductRepositoryProtocol {
    func fetchProducts(limit: Int, skip: Int) async throws -> [Product]
    func fetchProduct(by id: Int) async throws -> Product?
}

class ProductRepository: ProductRepositoryProtocol {
    private let networkService: NetworkServiceProtocol
    private let cache = NSCache<NSString, NSData>()
    
    init(networkService: NetworkServiceProtocol = NetworkService.shared) {
        self.networkService = networkService
    }
    
    func fetchProducts(limit: Int = 10, skip: Int = 0) async throws -> [Product] {
        let endpoint = "/products?limit=\(limit)&skip=\(skip)"
        
        do {
            let response: ProductResponse = try await networkService.fetch(from: endpoint)
            
            // Cache the product data
            if let data = try? JSONEncoder().encode(response.products) {
                cache.setObject(data as NSData, forKey: "products_\(skip)" as NSString)
            }
            
            return response.products
        } catch {
            // If network fails, try to load from cache
            if let cachedData = cache.object(forKey: "products_\(skip)" as NSString) as Data?,
               let cachedProducts = try? JSONDecoder().decode([Product].self, from: cachedData) {
                return cachedProducts
            }
            throw error
        }
    }
    
    func fetchProduct(by id: Int) async throws -> Product? {
        let endpoint = "/products/\(id)"
        
        do {
            let product: Product = try await networkService.fetch(from: endpoint)
            
            // Cache individual product
            if let data = try? JSONEncoder().encode(product) {
                cache.setObject(data as NSData, forKey: "product_\(id)" as NSString)
            }
            
            return product
        } catch {
            // Try cache
            if let cachedData = cache.object(forKey: "product_\(id)" as NSString) as Data?,
               let cachedProduct = try? JSONDecoder().decode(Product.self, from: cachedData) {
                return cachedProduct
            }
            throw error
        }
    }
}
