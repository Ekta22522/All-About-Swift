//
//  login.swift
//  PracticeSession
//
//  Created by Ekta Rai on 25/06/2026.
//

struct LoginRequest: Codable{
    let username : String
    let password : String
}

struct LoginResponse: Codable {
    let token: String
}
