//
//  LoginViewModel.swift
//  PracticeSession
//
//  Created by Ekta Rai on 25/06/2026.
//

import Foundation
import Combine
import Observation


@Observable
final class LoginViewModel {

    var username = ""
    var password = ""
    var isLoading = false
    
    var errorMessage: String?
    
    var token: String?
    
    private let loginService : LoginAPIProtocol
    
    
    init(loginService: LoginAPIProtocol = MockLoginAPI()) {
        self.loginService = loginService
    }
    

    func loginUser() async {
        
        isLoading = true
        
        defer { isLoading = false }
        
        do {
            let loginRequest = LoginRequest(username: username, password: password)
            let loginResponse = try await self.loginService.login(req: loginRequest)
            self.token = loginResponse.token
        } catch let error{
            self.errorMessage = error.localizedDescription
        }
      

        
    }
}
