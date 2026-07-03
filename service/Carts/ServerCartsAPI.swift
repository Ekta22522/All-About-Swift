//
//  ServerCartsAPI.swift
//  PracticeSession
//
//  Created by Ekta Rai on 25/06/2026.
//

import Foundation
import Combine

struct ServerCartsAPI: CartsAPIProtocol {
    
    func fetchCarts() async throws -> [Cart] {
        
        let url = URL(string: "https://fakestoreapi.com/carts")!
        
        let (data, _) = try await URLSession.shared.data(from: url)
        
        let carts = try JSONDecoder().decode([Cart].self, from: data)
        
        return carts
    }
}
