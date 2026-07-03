//
//  ProductViewModel.swift
//  PracticeSession
//
//  Created by Ekta Rai on 18/06/2026.
//
import Combine
import Foundation


final class ProductViewModel:ObservableObject{
    
    @Published var products: [Product] = []
    @Published var isLoading = false
    
    
    private let productService: ProductAPIProtocol
    
    
    init(service: ProductAPIProtocol = MockProductAPI()){ // product api protocol ley kunai euta use garna help garxa like mockProductApi                                                       or ServerProduct API
        self.productService = service
    }
    
    
    func fetchProducts() async {
        
        self.isLoading = true
        
        defer { self.isLoading = false }
        
        do {
            self.products = try await productService.fetchProducts()
        } catch let error {
            
        }
        
    }
    
}
