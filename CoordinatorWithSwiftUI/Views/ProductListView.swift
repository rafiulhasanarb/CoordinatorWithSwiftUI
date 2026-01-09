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
    
    init(repository: ProductRepositoryProtocol) {
        _viewModel = StateObject(wrappedValue: ProductListViewModel(repository: repository))
    }
    
    var body: some View {
        List {
            ForEach(viewModel.products) { product in
                ProductRowView(product: product)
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
            
            if viewModel.isLoading {
                ProgressView()
                    .frame(maxWidth: .infinity, alignment: .center)
            }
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
}

// MARK: - Product Row View
struct ProductRowView: View {
    let product: Product
    
    var body: some View {
        HStack(spacing: 12) {
            // Async image loading
            AsyncImage(url: URL(string: product.thumbnail)) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                ProgressView()
            }
            .frame(width: 60, height: 60)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            
            VStack(alignment: .leading, spacing: 4) {
                Text(product.title)
                    .font(.headline)
                    .lineLimit(1)
                
                Text(product.category)
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                HStack {
                    Text("$\(product.price, specifier: "%.2f")")
                        .font(.subheadline)
                        .foregroundColor(.primary)
                    
                    Text("$\(product.discountedPrice, specifier: "%.2f")")
                        .font(.subheadline.bold())
                        .foregroundColor(.green)
                    
                    Spacer()
                    
                    HStack(spacing: 2) {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                            .font(.caption)
                        Text("\(product.rating, specifier: "%.1f")")
                            .font(.caption)
                    }
                }
            }
        }
        .padding(.vertical, 4)
    }
}
