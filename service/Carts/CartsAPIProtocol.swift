//
//  CartsAPIProtocol.swift
//  PracticeSession
//
//  Created by Ekta Rai on 25/06/2026.
//


protocol CartsAPIProtocol {
    func fetchCarts() async throws -> [Cart]
}

