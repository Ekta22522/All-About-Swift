//
//  ProductDetailViewModel.swift
//  PracticeSession
//
//  Created by Ekta Rai on 20/06/2026.
//

import Combine
import Foundation

final class ProductDetailViewModel:ObservableObject{
    @Published var product: Product?
    @Published var isLoading = false
    
    
    func fetchProductDetail(productId:Int){
        let url = URL(string:"https://fakestoreapi.com/products/\(productId)")!
        URLSession.shared.dataTask(with: url){data,response, error in
            if let error = error{
                print(error)
                return
            }
            
            guard let data = data else{
                return
            }
            do{
                let product = try JSONDecoder().decode(Product.self, from: data)
                DispatchQueue.main.async{
                    self.product = product
                    self.isLoading = true
                }
            }catch{
                print(error)
            }
        }.resume()
    }
    
}
