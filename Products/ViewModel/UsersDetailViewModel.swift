//
//  UsersDetailViewModel.swift
//  PracticeSession
//
//  Created by Ekta Rai on 20/06/2026.
//

//
//  ProductDetailViewModel.swift
//  PracticeSession
//
//  Created by Ekta Rai on 20/06/2026.
//

import Combine
import Foundation

final class UsersDetailViewModel:ObservableObject{
    @Published var user: User?
    @Published var isLoading = false
    
    
    func fetchUserDetail(userId:Int){
        let url = URL(string:"https://fakestoreapi.com/users/\(userId)")!
        URLSession.shared.dataTask(with: url){data,response, error in
            if let error = error{
                print(error)
                return
            }
            
            guard let data = data else{
                return
            }
            do{
                let user = try JSONDecoder().decode(User.self, from: data)
                DispatchQueue.main.async{
                    self.user = user
                    self.isLoading = true
                }
            }catch{
                print(error)
            }
        }.resume()
    }
    
}
