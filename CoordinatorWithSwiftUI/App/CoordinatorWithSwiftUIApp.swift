//
//  CoordinatorWithSwiftUIApp.swift
//  CoordinatorWithSwiftUI
//
//  Created by Rafiul Hasan on 1/9/26.
//

import SwiftUI

@main
struct CoordinatorWithSwiftUIApp: App {
    
    @StateObject private var coordinator = AppCoordinator()
    
    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $coordinator.path) {
                coordinator.build(route: .productList)
                    .navigationDestination(for: Route.self) { route in
                        coordinator.build(route: route)
                    }
            }
            .environmentObject(coordinator)
        }
    }
}
