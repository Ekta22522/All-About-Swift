//
//  ServerUsersAPI.swift
//  PracticeSession
//
//  Created by Ekta Rai on 25/06/2026.
//

import Foundation
struct ServerUsersAPI : UsersAPIProtocol{
    func fetchUsers() async throws -> [User] {
       let url = URL(string: "https://fakestoreapi.com/users")!

            let (data, _) = try await URLSession.shared.data(from: url)

            let users = try JSONDecoder().decode([User].self, from: data)

            return users
        }
    }


