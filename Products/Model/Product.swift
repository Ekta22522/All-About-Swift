//
//  Product.swift
//  PracticeSession
//
//  Created by Ekta Rai on 18/06/2026.
//

import Foundation

struct Product: Codable, Identifiable{
    let id : Int
    let title: String
    let price: Double
    let description: String
    let category: String
    let image: String
}
