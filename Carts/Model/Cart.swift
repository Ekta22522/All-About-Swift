//
//  Carts.swift
//  PracticeSession
//
//  Created by Ekta Rai on 21/06/2026.
//

import Foundation

struct Cart : Codable, Identifiable{
    let id : Int
    let userId : Int
    let date: String
    let products : [CartProduct]
}

