//
//  ProductListView.swift
//  CoordinatorWithSwiftUI
//
//  Created by Rafiul Hasan on 1/9/26.
//

import SwiftUI

struct ProductListView: View {
    
    @StateObject private var viewModel: ProductListViewModel
    @EnvironmentObject private var coordinator: AppCoordinator
    
    @State private var searchText = ""
    
    private let gridColumns = [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)]
    
    init(repository: ProductRepositoryProtocol) {
        _viewModel = StateObject(wrappedValue: ProductListViewModel(repository: repository))
    }
    
    var filteredProducts: [Product] {
        if searchText.isEmpty {
            return viewModel.products
        } else {
            return viewModel.products.filter { product in
                product.title.lowercased().contains(searchText.lowercased())
            }
        }
    }
    
    var body: some View {
        VStack(spacing: 0) {
            searchBar            
            productsGridView
        }
        .navigationTitle("Products")
        .task {
            await viewModel.fetchProducts()
        }
        .alert("Error", isPresented: $viewModel.showError) {
            Button("OK") { }
        } message: {
            Text(viewModel.errorMessage)
        }
    }
    
    // MARK: - Search Bar View
    private var searchBar: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.gray)
            
            TextField("Search products...", text: $searchText)
                .textFieldStyle(PlainTextFieldStyle())
                .autocapitalization(.none)
                .disableAutocorrection(true)
            
            if !searchText.isEmpty {
                Button {
                    searchText = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.gray)
                }
            }
        }
        .padding(10)
        .background(Color(.systemGray6))
        .cornerRadius(10)
        .padding(.horizontal)
        .padding(.vertical, 8)
    }
    
    // MARK: - Products Grid View
    private var productsGridView: some View {
        ScrollView {
            LazyVGrid(columns: gridColumns, spacing: 12) {
                ForEach(filteredProducts) { product in
                    ProductGridItemView(product: product)
                        .onTapGesture {
                            coordinator.push(.productDetail(product))
                        }
                        .onAppear {
                            // Load more when the last product appears
                            if product.id == viewModel.products.last?.id {
                                Task {
                                    await viewModel.loadMoreProducts()
                                }
                            }
                        }
                }
            }
            .padding(.horizontal)
            
            // Loading indicator at bottom
            if viewModel.isLoading {
                ProgressView()
                    .padding(.vertical, 20)
            }
            
            // Empty state when no products found
            if filteredProducts.isEmpty && !viewModel.isLoading {
                VStack(spacing: 20) {
                    Image(systemName: "magnifyingglass")
                        .font(.system(size: 50))
                        .foregroundColor(.gray)
                    
                    Text(searchText.isEmpty ? "No products available" : "No products found")
                        .font(.headline)
                        .foregroundColor(.gray)
                    
                    if !searchText.isEmpty {
                        Button("Clear Search") {
                            searchText = ""
                        }
                        .buttonStyle(.bordered)
                    }
                }
                .padding(.vertical, 50)
            }
        }
    }
    
}
