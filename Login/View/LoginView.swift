//
//  LoginView.swift
//  PracticeSession
//
//  Created by Ekta Rai on 25/06/2026.
//

import SwiftUI

struct LoginView: View {

    @State var viewModel = LoginViewModel()


    var body: some View {

        ZStack {

            RoundedRectangle(cornerRadius: 25)
                .fill(Color.white)
                .shadow(radius: 20)
                .frame(width: 350, height: 500)

            VStack(spacing: 20) {

                Text("Login")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding()

                // Username
                HStack(spacing: 20) {

                    Image(systemName: "person.fill")
                        .font(.title)

                    TextField("Username", text: $viewModel.username)
                        .padding(.horizontal)
                        .frame(width: 250, height: 50)
                        .background(Color.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: 5)
                                .stroke(Color.gray, lineWidth: 1)
                        )
                    
                }

                // Password
                HStack(spacing: 20) {

                    Image(systemName: "lock.fill")
                        .font(.title)

                    SecureField("Password", text: $viewModel.password)
                        .padding(.horizontal)
                        .frame(width: 250, height: 50)
                        .background(Color.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: 5)
                                .stroke(Color.gray, lineWidth: 1)
                        )
                }

                // Login Button
                Button {
                    Task {
                       await viewModel.loginUser()
                    }

                } label: {
                    
                    if viewModel.isLoading {
                        ProgressView()
                    } else {
                        Text("Login")
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .frame(width: 150, height: 50)
                            .background(Color.blue)
                            .cornerRadius(10)
                    }
                }
                .padding(.top, 20)
                
                
                if let errorMessage = viewModel.errorMessage {
                    Text(errorMessage)
                }
                
                if let token = viewModel.token {
                    Text("Login Successful with: \(token)")
                }
                

            }
        }
        .background(Color(.systemGray6).ignoresSafeArea())
    }
}

#Preview {
    LoginView()
}
