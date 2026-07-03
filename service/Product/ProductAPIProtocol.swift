//
//  ProductAPiProtocol.swift
//  PracticeSession
//
//  Created by Ekta Rai on 23/06/2026.
//


protocol ProductAPIProtocol {
    func fetchProducts() async throws -> [Product]
}
