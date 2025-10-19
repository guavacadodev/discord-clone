//
//  ChatRoomView.swift
//  discord-clone
//
//  Created by Jake Woodall on 10/18/25.
//

import SwiftUI

struct ChatRoomView: View {
    @State var message = ""
    var mockMessages = [
        Message(id: 1, createdAt: .now, username: "Diego", text: "Welcome", imageURL: "welcome"),
        Message(id: 1, createdAt: .now, username: "Diego", text: "Welcome", imageURL: "welcome"),
        Message(id: 1, createdAt: .now, username: "Diego", text: "Welcome", imageURL: "welcome")
    ]
    var body: some View {
        VStack(alignment: .leading) {
            ScrollView {
                VStack {
                    VStack(alignment: .leading) {
                        Image(systemName: "number")
                            .imageScale(.large)
                            .padding()
                            .background {
                                Circle()
                                    .fill(Color(uiColor: .systemGray6))
                            }
                            .padding(.bottom, 24)
                        Text("Welcome to general")
                            .font(.title2)
                            .bold()
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    
                    LazyVStack {
                        ForEach(mockMessages) { message in
                            HStack(alignment: .top) {
                                Image(message.imageURL)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 48, height: 48)
                                
                                VStack(alignment: .leading) {
                                    HStack {
                                        Text(message.username)
                                            .bold()
                                        
                                        Text(message.createdAt.formatted())
                                            .font(.caption)
                                    }
                                    
                                    Text(message.text)
                                }
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.horizontal)
                            .padding(.bottom, 8)
                        }
                    }
                }
            }
            
            Divider()
                .overlay {
                    Color.black
                }
            
            HStack {
                TextField("Message #general", text: $message)
                    .padding()
                    .background {
                        Capsule()
                            .fill(Color(uiColor: .systemGray6))
                    }
                Button {
                    
                } label: {
                    Image(systemName: "arrow.up.circle.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 32)
                        .foregroundStyle(Color(uiColor: .systemGray6))
                        .background {
                            Circle()
                                .fill(.gray)
                        }
                }
                .frame(height: 70)
            }
            .padding(.horizontal, 8)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    }
}

#Preview {
    ChatRoomView()
}
