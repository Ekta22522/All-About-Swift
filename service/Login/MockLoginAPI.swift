//
//  MockLoginAPI.swift
//  PracticeSession
//
//  Created by Ekta Rai on 01/07/2026.
//

import Foundation
import Combine

class MockLoginAPI : LoginAPIProtocol{
    
    private let dummydb : [User]=[
        .init(id: 1, username: "Ekta", email: "ekatrai826@gmail.com", password: "1234"),
        .init(id:2, username: "nabin", email:"nabin@gmail.com", password:"1234" )
    ]
    
    
    
    func login(req: LoginRequest) async throws-> LoginResponse{
        
        if (req.username.isEmpty) {
            throw LoginError.invalidUsername
        }
        
        if (req.password.count <= 3) {
            throw LoginError.invalidPassword
        }
        
        
        let isUserAvailableInDB = dummydb.contains { user in
            let isValidUser = user.username.lowercased() == req.username.lowercased() && user.password == req.password
            return isValidUser
        }
        
        guard isUserAvailableInDB else {
            throw LoginError.invalidCredentials
        }
        return LoginResponse(token: "toke:1234567890")

    }
    
    
    
    
}
