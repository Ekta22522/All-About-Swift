//
//  MockCartsAPI.swift
//  PracticeSession
//
//  Created by Ekta Rai on 25/06/2026.
//

import Foundation

struct MockCartsAPI: CartsAPIProtocol {
    
    func fetchCarts() async throws -> [Cart] {
        
        return [
            Cart(
                id: 1,
                userId: 1,
                date: "2026-06-25",
                products: [
                    CartProduct(id: 1, quantity: 2),
                    CartProduct(id: 3, quantity: 1)
                ]
            ),
            
            Cart(
                id: 2,
                userId: 2,
                date: "2026-06-24",
                products: [
                    CartProduct(id: 5, quantity: 3),
                    CartProduct(id: 8, quantity: 1)
                ]
            ),
            
            Cart(
                id: 3,
                userId: 3,
                date: "2026-06-23",
                products: [
                    CartProduct(id: 2, quantity: 4),
                    CartProduct(id: 6, quantity: 2)
                ]
            )
        ]
    }
}
