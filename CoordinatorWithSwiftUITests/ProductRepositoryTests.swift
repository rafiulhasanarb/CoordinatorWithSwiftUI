//
//  ProductRepositoryTests.swift
//  CoordinatorWithSwiftUITests
//
//  Created by Rafiul Hasan on 1/9/26.
//

import XCTest
@testable import CoordinatorWithSwiftUI

final class ProductRepositoryTests: XCTestCase {

    var repository: ProductRepository!
    var mockNetworkService: MockNetworkService!
    
    override func setUp() {
        super.setUp()
        mockNetworkService = MockNetworkService()
        repository = ProductRepository(networkService: mockNetworkService)
    }
    
    override func tearDown() {
        repository = nil
        mockNetworkService = nil
        super.tearDown()
    }
    
    func testFetchProductsSuccess() async throws {
        // Given
        let mockProducts = [
            Product(id: 1, title: "Test Product", description: "Test", price: 10.0, discountPercentage: 5.0, rating: 4.5, stock: 10, brand: "Test", category: "Test", thumbnail: "", images: [])
        ]
        let mockResponse = ProductResponse(products: mockProducts, total: 1, skip: 0, limit: 10)
        mockNetworkService.mockResult = .success(mockResponse)
        
        // When
        let products = try await repository.fetchProducts()
        
        // Then
        await MainActor.run {
            XCTAssertEqual(products.count, 1)
            XCTAssertEqual(products.first?.title, "Test Product")
        }
    }
    
    func testFetchProductsCacheFallback() async throws {
        // Given
        mockNetworkService.mockResult = .failure(NetworkError.invalidResponse)
        
        // When
        let products = try? await repository.fetchProducts()
        
        // Then
        await MainActor.run {
            XCTAssertNil(products) // Should be nil since cache is empty initially
        }
    }
    
    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testExample() throws {
        // This is an example of a functional test case.
        // Use XCTAssert and related functions to verify your tests produce the correct results.
        // Any test you write for XCTest can be annotated as throws and async.
        // Mark your test throws to produce an unexpected failure when your test encounters an uncaught error.
        // Mark your test async to allow awaiting for asynchronous code to complete. Check the results with assertions afterwards.
    }

    func testPerformanceExample() throws {
        // This is an example of a performance test case.
        self.measure {
            // Put the code you want to measure the time of here.
        }
    }

}

// MARK: - Mock Network Service
class MockNetworkService: NetworkServiceProtocol {
    
    var mockResult: Result<Any, Error>?
    
    func fetch<T>(from endpoint: String) async throws -> T where T : Decodable {
        guard let result = mockResult else {
            throw NetworkError.unknown(NSError(domain: "", code: -1))
        }
        
        switch result {
        case .success(let data):
            if let typedData = data as? T {
                return typedData
            } else {
                throw NetworkError.decodingError
            }
        case .failure(let error):
            throw error
        }
    }
}
