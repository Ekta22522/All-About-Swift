//
//  CartProduct.swift
//  PracticeSession
//
//  Created by Ekta Rai on 23/06/2026.
//
import Foundation

struct CartProduct:Identifiable, Codable {
    let id: Int
    let quantity: Int
    

    
    
    enum CodingKeys: String, CodingKey {
            case id = "productId"
            case quantity
        }
    
    
//    init(from decoder: Decoder) throws {
//            let container = try decoder.container(keyedBy: CodingKeys.self)
//            id = try container.decode(Int.self, forKey: .id)
//            quantity = try container.decode(Int.self, forKey: .quantity)
//        }
}
