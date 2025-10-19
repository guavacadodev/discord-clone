//
//  DiscordTextField.swift
//  discord-clone
//
//  Created by Jake Woodall on 10/18/25.
//

import SwiftUI

struct DiscordTextField: View {
    @Binding var text: String
    var header: String
    var placeholder: String
    var body: some View {
        Text(header)
            .font(.footnote)
            .textCase(.uppercase)
            .frame(maxWidth: .infinity, alignment: .leading)
        
        TextField(placeholder, text: $text)
            .autocorrectionDisabled()
            .textInputAutocapitalization(.never)
            .padding()
            .background(.ultraThinMaterial)
    }
}

#Preview {
    DiscordTextField(text: .constant(""), header: "Account Info", placeholder: "Name")
}
