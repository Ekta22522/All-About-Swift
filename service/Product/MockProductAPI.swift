//
//  ProductAPI.swift
//  PracticeSession
//
//  Created by Ekta Rai on 23/06/2026.
//

struct MockProductAPI: ProductAPIProtocol {
    
    func fetchProducts() async throws -> [Product]  {
        
        let dummyProducts: [Product] = [
            
         
            .init(
                id: 1,
                title: "iPhone 16 Pro",
                price: 1299.99,
                description: "Latest Apple smartphone with A18 Pro chip.",
                category: "Electronics",
                image: "https://example.com/iphone16pro.jpg"
            ),

            .init(
                id: 2,
                title: "MacBook Air M4",
                price: 1499.99,
                description: "Lightweight laptop with powerful M4 chip.",
                category: "Electronics",
                image: "https://example.com/macbookairm4.jpg"
            ),

            Product(
                id: 3,
                title: "Nike Air Max",
                price: 149.99,
                description: "Comfortable running shoes for everyday use.",
                category: "Footwear",
                image: "https://example.com/nikeairmax.jpg"
            ),

            Product(
                id: 4,
                title: "Sony WH-1000XM6",
                price: 399.99,
                description: "Premium noise-cancelling wireless headphones.",
                category: "Accessories",
                image: "https://example.com/sonyxm6.jpg"
            ),

            Product(
                id: 5,
                title: "Leather Backpack",
                price: 79.99,
                description: "Stylish and durable backpack for daily use.",
                category: "Fashion",
                image: "https://example.com/backpack.jpg"
            )
        ]
        
        return dummyProducts
        
    }
    
}
