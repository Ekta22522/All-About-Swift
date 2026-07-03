//
//  CartsView.swift
//  PracticeSession
//
//  Created by Ekta Rai on 21/06/2026.
//

import SwiftUI

struct CartsView: View {
    @StateObject var viewModel = CartsViewModel()
    var body: some View {
        List(viewModel.carts, id: \.id) { cart in
            HStack{
                Text("Cart: \(cart.id)")
                Spacer()
                Text("Date: \(cart.date)")
            }
        }
        .task{
            await viewModel.fetchCarts()
        }
    }
    
}
    
    #Preview {
        CartsView()
    }

