//
//  CartsViewModel.swift
//  PracticeSession
//
//  Created by Ekta Rai on 21/06/2026.
//

import Foundation
import Combine

final class CartsViewModel : ObservableObject{
    @Published var carts : [Cart] = []
    @Published var isLoading = false
    
    private let CartsService: CartsAPIProtocol
    init(service: CartsAPIProtocol = MockCartsAPI()){ // product api protocol ley kunai euta use garna help garxa like mockProductApi                                                       or ServerProduct API
        self.CartsService = service
    }
    
    func fetchCarts() async {
        
        self.isLoading = true
        
        defer { self.isLoading = false }
        
        do {
            self.carts = try await CartsService.fetchCarts()
        } catch let error {
            
        }
        
    }
}
