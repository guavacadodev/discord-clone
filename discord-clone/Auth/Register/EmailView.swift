//
//  EmailView.swift
//  discord-clone
//
//  Created by Jake Woodall on 10/18/25.
//

import SwiftUI

struct EmailView: View {
    @Environment(\.authViewModel) var viewModel
    var body: some View {
        @Bindable var viewModel = viewModel
        VStack {
            Text("Enter email")
                .font(.title)
                .bold()
            
            DiscordTextField(text: $viewModel.registerEmail, header: "Email Address", placeholder: "Email")
            
            NavigationLink {
                NameView()
                    .environment(viewModel)
            } label: {
                Text("Next")
                    .padding()
                    .frame(maxWidth: .infinity)
                    .foregroundStyle(.white)
                    .background(.discord)
            }
            .disabled(viewModel.registerEmail.isEmpty)
            
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background(Color(.background))
        .preferredColorScheme(.dark)
    }
}

#Preview {
    NavigationStack {
        EmailView()
    }
}
