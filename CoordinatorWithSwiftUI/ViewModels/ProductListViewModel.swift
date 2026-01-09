//
//  ProductListViewModel.swift
//  CoordinatorWithSwiftUI
//
//  Created by Rafiul Hasan on 1/9/26.
//

import Combine
import Foundation

@MainActor
class ProductListViewModel: ObservableObject {
    
    @Published var products: [Product] = []
    @Published var isLoading = false
    @Published var showError = false
    @Published var errorMessage = ""
    
    private let repository: ProductRepositoryProtocol
    private var currentSkip = 0
    private let limit = 20
    private var totalProducts = 0
    private var canLoadMore = true
    private var allProducts: [Product] = []
    
    init(repository: ProductRepositoryProtocol) {
        self.repository = repository
    }
    
    func fetchProducts() async {
        guard !isLoading else { return }
        
        isLoading = true
        defer { isLoading = false }
        
        do {
            let fetchedProducts = try await repository.fetchProducts(limit: limit, skip: currentSkip)
            self.allProducts.append(contentsOf: fetchedProducts)
            self.products = allProducts
            self.currentSkip += fetchedProducts.count
            self.canLoadMore = fetchedProducts.count == limit
        } catch {
            handleError(error)
        }
    }
    
    func loadMoreProducts() async {
        guard !isLoading && canLoadMore else { return }
        
        isLoading = true
        defer { isLoading = false }
        
        do {
            let fetchedProducts = try await repository.fetchProducts(limit: limit, skip: currentSkip)
            self.allProducts.append(contentsOf: fetchedProducts)
            self.products = allProducts
            self.currentSkip += fetchedProducts.count
            self.canLoadMore = fetchedProducts.count == limit
        } catch {
            handleError(error)
        }
    }
    
    func searchProducts(by text: String) {
        if text.isEmpty {
            products = allProducts
        } else {
            products = allProducts.filter { product in
                product.title.lowercased().contains(text.lowercased())
            }
        }
    }
    
    private func handleError(_ error: Error) {
        errorMessage = error.localizedDescription
        showError = true
    }
}
