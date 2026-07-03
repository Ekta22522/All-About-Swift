//
//  LoginAPIProtocol.swift
//  PracticeSession
//
//  Created by Ekta Rai on 01/07/2026.
//



enum LoginError: Error {
    case invalidCredentials
    case invalidUsername
    case invalidPassword
}

protocol LoginAPIProtocol{

    func login(req: LoginRequest) async throws -> LoginResponse
}
