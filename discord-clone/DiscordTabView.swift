//
//  DiscordTabView.swift
//  discord-clone
//
//  Created by Jake Woodall on 10/17/25.
//

import SwiftUI

struct DiscordTabView: View {
    @State var selectedTab: Int = 0
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tag(0)
                .tabItem {
                    Image(systemName: "house.fill")
                }
            UserSearchView()
                .tag(1)
                .tabItem {
                    Image(systemName: "magnifyingglass")
                }
            ProfileView()
                .tag(2)
                .tabItem {
                    Image(systemName: "person")
                }
        }
    }
}

#Preview {
    DiscordTabView()
}
