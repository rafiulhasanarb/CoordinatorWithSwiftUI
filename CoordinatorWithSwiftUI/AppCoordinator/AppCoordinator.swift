//
//  AppCoordinator.swift
//  CoordinatorWithSwiftUI
//
//  Created by Rafiul Hasan on 1/9/26.
//

import Combine
import SwiftUI
import Foundation

enum Route: Hashable {
    case productList
    case productDetail(Product)
}

class AppCoordinator: ObservableObject {
    @Published var path = NavigationPath()
    
    func push(_ route: Route) {
        path.append(route)
    }
    
    func pop() {
        path.removeLast()
    }
    
    func popToRoot() {
        path.removeLast(path.count)
    }
    
    @ViewBuilder
    func build(route: Route) -> some View {
        switch route {
        case .productList:
            ProductListView(repository: ProductRepository())
        case .productDetail(let product):
            ProductDetailView(product: product)
        }
    }
}
