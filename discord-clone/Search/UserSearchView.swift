//
//  UserSearchView.swift
//  discord-clone
//
//  Created by Jake Woodall on 10/17/25.
//

import SwiftUI

struct UserSearchView: View {
    var users = ["jason", "jake", "john", "elon"]
    @State var userSearch = ""
    var body: some View {
        NavigationStack {
            List(users, id: \.self) { user in
                HStack {
                    Text(user.prefix(1))
                        .font(.largeTitle)
                        .frame(width: 32)
                        .padding()
                        .background {
                            Circle()
                                .fill(Color(.discord))
                        }
                    Text(user)
                        .font(.title3)
                }
            }
            .frame(maxHeight: .infinity)
            .background(Color(.background))
            .scrollContentBackground(.hidden)
            .searchable(text: $userSearch)
            .navigationTitle("Users")
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    UserSearchView()
}
