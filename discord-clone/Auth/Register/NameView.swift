//
//  NameView.swift
//  discord-clone
//
//  Created by Jake Woodall on 10/18/25.
//

import SwiftUI

struct NameView: View {
    @Environment(\.authViewModel) var viewModel
    var body: some View {
        @Bindable var viewModel = viewModel
        VStack {
            Text("What's your name?")
                .font(.title)
                .bold()
                .padding(.bottom, 24)
            
            DiscordTextField(text: $viewModel.registerDisplayName, header: "Display Name", placeholder: "")
            
            NavigationLink {
                UsernameView()
                    .environment(viewModel)
            } label: {
                Text("Next")
                    .padding()
                    .frame(maxWidth: .infinity)
                    .foregroundStyle(.white)
                    .background(.discord)
            }
            .disabled(viewModel.registerDisplayName.isEmpty)
            
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background(Color(.background))
        .preferredColorScheme(.dark)
    }
}

#Preview {
    NameView()
}
