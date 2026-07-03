//
//  UsersRowView.swift
//  PracticeSession
//
//  Created by Ekta Rai on 20/06/2026.
//

import SwiftUI

struct UserRowView: View {
    let user : User
    var body: some View {
        HStack {
            
            VStack(alignment: .leading) {
                
                Text(user.username)
                    .font(.headline)
          
                Text(user.email)
                    .font(.caption)
                
                Text(user.password)
                    .font(.default)
            }
        }
        
//        .background(
//            LinearGradient(
//                colors: [
//                    Color(.purple),
//                    Color(.blue)
//                ],
//                startPoint: .topLeading,
//                endPoint: .bottomTrailing
//            )
//        )
//        .cornerRadius(5)
//        .shadow(color: Color.black.opacity(0.5),
//                radius: 5, x: 0, y: 3)
//        .padding(.horizontal)
        
    }
    
}
    


#Preview {
    UserRowView(user: User.init(id: 1, username: "Ekta", email: "ektarai826@gmail.com", password: ""))
}
