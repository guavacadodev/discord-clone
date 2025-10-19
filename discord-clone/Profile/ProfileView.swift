//
//  ProfileView.swift
//  discord-clone
//
//  Created by Jake Woodall on 10/17/25.
//

import SwiftUI

struct ProfileView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    Color.yellow
                        .frame(height: 200)
                    
                    ZStack(alignment: .topLeading) {
                        Color.black
                            .frame(height: 140)
                        
                        VStack(alignment: .leading) {
                            Image("jason")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 100)
                                .clipShape(Circle())
                                .background {
                                    Circle()
                                        .fill(.black)
                                        .padding(-8)
                                }
                            Text("Jason Derulo")
                                .font(.title2)
                                .bold()
                            Text("jasonderulo")
                                .font(.callout)
                        }
                        .padding(.leading)
                        .offset(x: 0, y: -50)
                    }
                    
                    NavigationLink {
                        
                    } label: {
                        HStack {
                            Image(systemName: "person.crop.square.fill")
                                .foregroundStyle(.gray)
                            
                            Text("Account")
                                .foregroundStyle(.white)
                            
                            Spacer()
                            
                            Image(systemName: "chevron.right")
                                .foregroundStyle(.gray)
                        }
                        .padding()
                    }
                    .background(Color(uiColor: .systemGray4))
                    
                    Divider()
                    
                    NavigationLink {
                        
                    } label: {
                        HStack {
                            Image(systemName: "pencil")
                                .foregroundStyle(.gray)
                            
                            Text("Profile")
                                .foregroundStyle(.white)
                            
                            Spacer()
                            
                            Image(systemName: "chevron.right")
                                .foregroundStyle(.gray)
                        }
                        .padding()
                    }
                    .background(Color(uiColor: .systemGray4))
                    
                    Divider()
                    
                    Button {
                        Task {
                            do {
                                try await AuthService.shared.signOut()
                            } catch {
                                print(error.localizedDescription)
                            }
                        }
                    } label: {
                        Text("Logout")
                            .foregroundStyle(.red)
                    }
                    .padding()
                }
            }
            .background(Color(.background))
        }
        .preferredColorScheme(.dark)
        .background(Color(.background))
    }
}

#Preview {
    ProfileView()
}
