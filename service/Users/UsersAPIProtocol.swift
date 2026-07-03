//
//  UsersAPIPotocol.swift
//  PracticeSession
//
//  Created by Ekta Rai on 25/06/2026.
//

import Foundation
protocol UsersAPIProtocol{
    func fetchUsers() async throws -> [User]
}
