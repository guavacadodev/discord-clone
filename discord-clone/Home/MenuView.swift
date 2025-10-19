//
//  MenuView.swift
//  discord-clone
//
//  Created by Jake Woodall on 10/18/25.
//

import SwiftUI

struct Server: Identifiable  {
    var id: Int?
    let createdAt: Date
    let name: String
}

struct Channel: Identifiable, Equatable  {
    var id: Int?
    let createdAt: Date
    let name: String
}

struct MenuView: View {
    @State var selectedChannel: Channel?
    @State var showChannels = true
    var mockServers = [
        Server(id: 1, createdAt: .now, name: "iOS Dojo"),
        Server(id: 5, createdAt: .now, name: "Chicken Farm"),
        Server(id: 12, createdAt: .now, name: "Robloxers"),
        Server(id: 6, createdAt: .now, name: "Blender Community"),
        Server(id: 3, createdAt: .now, name: "ZBrush Experts"),
    ]
    
    var mockChannels = [
        Channel(id: 1, createdAt: .now, name: "general-chat"),
        Channel(id: 2, createdAt: .now, name: "farmers-help"),
        Channel(id: 12, createdAt: .now, name: "gaming-off-topic"),
        Channel(id: 6, createdAt: .now, name: "welcome-chat"),
        Channel(id: 3, createdAt: .now, name: "ios-discussion"),
    ]
    
    var body: some View {
        HStack(spacing: 0) {
            // Servers
            ScrollView {
                VStack {
                    ForEach(mockServers) { server in
                        Text(server.name.prefix(1))
                            .font(.largeTitle)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 8)
                            .background {
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(Color(.discord))
                            }
                    }
                    
                    Button {
                        
                    } label: {
                        Image(systemName: "plus")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 24)
                            .foregroundStyle(.green)
                            .background {
                                Circle()
                                    .fill(.ultraThinMaterial)
                                    .padding(-16)
                            }
                            .padding(.vertical)
                    }
                }
            }
            .frame(width: 60)
            .frame(maxHeight: .infinity, alignment: .topLeading)
            .padding(8)
            .background(.ultraThickMaterial)
            
            VStack(alignment: .leading) {
                HStack {
                    Text("iOS Dojo")
                        .bold()
                        .font(.title2)
                    Spacer()
                    
                    Image(systemName: "ellipsis")
                        .fontWeight(.heavy)
                }
                .padding(.bottom, 24)
                .padding(.trailing)
                
                Button {
                    withAnimation {
                        showChannels.toggle()
                    }
                } label: {
                    HStack(spacing: 0) {
                        Image(systemName: showChannels ? "chevron.down" : "chevron.right")
                            .frame(width: 24)
                        Text("Text Channels")
                            .textCase(.uppercase)
                            .font(.caption)
                            .bold()
                    }
                }
                .foregroundStyle(.gray)
                
                if showChannels {
                    ScrollView {
                        ForEach(mockChannels) { channel in
                            Button {
                                withAnimation {
                                    selectedChannel = channel
                                }
                            } label: {
                                HStack {
                                    Image(systemName: "number")
                                        .imageScale(.medium)
                                        .foregroundStyle(.gray)
                                    Text(channel.name)
                                        .font(.title3)
                                        .bold(selectedChannel == channel)
                                        .foregroundStyle(selectedChannel == channel ? .white : .gray)
                                }
                            }
                            .padding(8)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .foregroundStyle(.gray)
                            .background {
                                RoundedRectangle(cornerRadius: 5)
                                    .fill(selectedChannel == channel ? Color(uiColor: .systemGray3) : .clear)
                            }
                        }
                    }
                } else if let selectedChannel, !showChannels {
                    HStack {
                        Image(systemName: "number")
                            .foregroundStyle(.gray)
                        
                        Text(selectedChannel.name)
                            .font(.title3)
                            .bold()
                            .foregroundStyle(.white)
                    }
                    .padding(8)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background {
                        RoundedRectangle(cornerRadius: 5)
                            .fill(Color(uiColor: .systemGray3))
                    }
                }
            }
            .frame(maxHeight: .infinity, alignment: .topLeading)
            .frame(width: 250)
            .padding(.top, 60)
            .padding(.leading)
            .background {
                Color(.background)
            }
            .ignoresSafeArea(.all)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .preferredColorScheme(.dark)
    }
}

#Preview {
    MenuView()
}
