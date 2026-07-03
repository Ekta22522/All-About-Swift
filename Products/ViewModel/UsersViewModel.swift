//
//  UsersViewModel.swift
//  PracticeSession
//
//  Created by Ekta Rai on 20/06/2026.
//

import Foundation
import Combine
final class UsersViewModel:ObservableObject{
    @Published var users: [User] = []
    @Published var isLoading = false
    
    private let usersService: UsersAPIProtocol
    
    
    init(service: UsersAPIProtocol = ServerUsersAPI()){ // product api protocol ley kunai euta use garna help garxa like mockProductApi                                                       or ServerProduct API
        self.usersService = service
        
        
    }
    
    func fetchUsers() async {
        
        self.isLoading = true
        
        defer { self.isLoading = false }
        
        do {
            self.users = try await usersService.fetchUsers()
        } catch let error {
            
        }
        
    }
    
}
