//
//  ContentView.swift
//  discord-clone
//
//  Created by Jake Woodall on 10/17/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        if let user = AuthService.shared.currentUser {
            DiscordTabView()
        } else {
            AuthView()
        }
    }
}

#Preview {
    ContentView()
}
