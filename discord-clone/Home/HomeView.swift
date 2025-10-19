//
//  HomeView.swift
//  discord-clone
//
//  Created by Jake Woodall on 10/17/25.
//

import SwiftUI

struct HomeView: View {
    @State var showSideMenu: Bool = false
    
    var body: some View {
        ZStack {
            // Menu View
            MenuView()
            
            // Chat View
            ChatView(showSideMenu: $showSideMenu)
                .offset(x: showSideMenu ? 340 : 0)
            
            Color.black
                .opacity(showSideMenu ? 0.7 : 0)
                .offset(x: showSideMenu ? 340: 0)
                .ignoresSafeArea()
                .onTapGesture {
                    withAnimation {
                        showSideMenu = false
                    }
                }
        }
        .toolbar(showSideMenu ? .visible : .hidden, for: .tabBar)
    }
}

#Preview {
    HomeView()
}
