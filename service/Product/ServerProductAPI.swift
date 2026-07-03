//
//  ProductAPI.swift
//  PracticeSession
//
//  Created by Ekta Rai on 23/06/2026.
//

import Foundation

struct ServerProductAPI: ProductAPIProtocol {
    
    func fetchProducts() async throws -> [Product] {
        let url = URL(string: "https://fakestoreapi.com/products")!

        let (data, _) = try await URLSession.shared.data(from: url)

        let products = try JSONDecoder().decode([Product].self, from: data)

        return products
    }
}
