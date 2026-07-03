//
//  ProductRowView.swift
//  PracticeSession
//
//  Created by Ekta Rai on 20/06/2026.
//

import SwiftUI

struct ProductRowView: View {
    let product:Product
    var body: some View {
        HStack {
            
//            AsyncImage(url: URL(string: product.image)) { image in
//                image
//                    .resizable()
//                    .scaledToFit()
//            } placeholder: {
//                ProgressView()
//            }
//            .frame(width: 80, height: 80)
            
            VStack(alignment: .leading) {
                
                Text(product.title)
                    .font(.headline)
                    .lineLimit(2)
                
                Text(product.description)
                    .lineLimit(3)
                    .font(.caption)
                
                Text("$\(product.price)")
            }
        }
        
        .background(
            LinearGradient(
                colors: [
                    Color(.systemGray6),
                    Color(.blue)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .cornerRadius(5)
        .shadow(color: Color.black.opacity(0.5),
                radius: 5, x: 0, y: 3)
        .padding(.horizontal)
        
    }
    
}
#Preview {
    let product = Product.init(id: 1, title: "Nabin", price: 2.00, description: "Hello its me Nabin Rai", category: "Male", image: "")
    ProductRowView(product: product)
}

