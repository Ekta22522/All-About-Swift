//
//  UsersView.swift
//  PracticeSession
//
//  Created by Ekta Rai on 20/06/2026.
//

import SwiftUI
import Foundation

struct UsersView: View {
    @StateObject var viewModel = UsersViewModel()
    
    var body: some View {
       
            NavigationStack{
                VStack{
                    if viewModel.isLoading{
                        Text("Users")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(.blue)
                        
                    }
                    
                    
                    List(viewModel.users, id: \.id) { user in
                        NavigationLink {
                            UserDetailView(userId: user.id)
                        } label: {
                            UserRowView(user: user)
                        }
                    
                    }.task{
                       await viewModel.fetchUsers()
                    }
                    
                }
                
            }
        }
        
    }


#Preview {
    UsersView()
}
