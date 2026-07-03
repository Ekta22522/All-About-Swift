//
//  ProductView.swift
//  PracticeSession
//
//  Created by Ekta Rai on 18/06/2026.
//

import SwiftUI
import Foundation

struct ProductsView: View {
    @StateObject var viewModel = ProductViewModel()
    var body: some View {
        NavigationStack{
            VStack{
                if viewModel.isLoading{
                    Text("Products")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.blue)
                    
                }
                
                
                List(viewModel.products) { product in
                    
                    NavigationLink{
                        ProductDetailView(productId:product.id)
                    }label:{
                        ProductRowView(product:product)
                        
                    }
                }.task{
                   await viewModel.fetchProducts()
                }
                
            }
            
        }
    }
}
#Preview {
    ProductsView()
}
