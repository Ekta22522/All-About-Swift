//
//  UsersDetailview.swift
//  PracticeSession
//
//  Created by Ekta Rai on 21/06/2026.
//

//
//  ProductDetail.swift
//  PracticeSession
//
//  Created by Ekta Rai on 20/06/2026.
//

import SwiftUI
import Foundation

struct UserDetailView: View {
    @StateObject var viewModel = UsersDetailViewModel()
    let userId:Int
    var body: some View {
       

            VStack{
            
                Text(viewModel.user?.username ?? "no products")
                Text(viewModel.user?.email ?? "no products")
                Text(viewModel.user?.password
                     ?? "no products")
               
                
            }
            .background(Color.yellow)
            .task{
                await viewModel.fetchUserDetail(userId:userId)
            }
        }
    
}

#Preview {
    ProductDetailView(productId: 1)
}
