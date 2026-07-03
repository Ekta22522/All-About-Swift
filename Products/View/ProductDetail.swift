//
//  ProductDetail.swift
//  PracticeSession
//
//  Created by Ekta Rai on 20/06/2026.
//

import SwiftUI
import Foundation

struct ProductDetailView: View {
    @StateObject var ViewModel = ProductDetailViewModel()
    let productId:Int
    var body: some View {
       

            VStack{
            
                Text(ViewModel.product?.title ?? "no products")
                Text(ViewModel.product?.description ?? "no products")
                Text(ViewModel.product?.category
                     ?? "no products")
              
                
                
            }
            .background(Color.yellow)
            .task{
                ViewModel.fetchProductDetail(productId:productId)
            }
        }
    
}

#Preview {
    ProductDetailView(productId: 1)
}
