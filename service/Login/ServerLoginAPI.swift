//
//  ServerLoginAPI.swift
//  PracticeSession
//
//  Created by Ekta Rai on 01/07/2026.
//

import Foundation
import Combine

struct ServerLoginAPI : LoginAPIProtocol{
    
    
    func login(req: LoginRequest) async throws-> LoginResponse{
        
        
        if (req.username.isEmpty) {
            throw LoginError.invalidUsername
        }
        
        if (req.password.count <= 3) {
            throw LoginError.invalidPassword
        }
        
        let body = [
            "username": req.username,
            "password": req.password
        ]
        
        let url = URL(string: "https://fakestoreapi.com/auth/login")!
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            let result = try JSONDecoder().decode(LoginResponse.self, from: data)
            return result
        } catch let error {
            print("=============\(error.localizedDescription)================")
            throw error
        }
        
        
    }
        
    
}
