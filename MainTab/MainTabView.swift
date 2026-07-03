//
//  MainTabView.swift
//  PracticeSession
//
//  Created by Ekta Rai on 23/06/2026.
//



import SwiftUI

struct MainTabView: View {
    
    var body: some View {
        TabView{
            ProductsView()
                .tabItem {
                    Label("Products", systemImage: "house")
                }

            CartsView()
                .tabItem {
                    Label("Carts", systemImage: "magnifyingglass")
                }
            
            UsersView()
                .tabItem {
                    Label("Users", systemImage: "magnifyingglass")
                }
        }
    }
}



#Preview {
    MainTabView()
}
