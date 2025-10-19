//
//  AuthService.swift
//  discord-clone
//
//  Created by Jake Woodall on 10/18/25.
//

import SwiftUI
import Supabase

enum Secrets {
    static let supabaseURL = "https://lhuxtheefbisqcpjdqpl.supabase.co"
    static let supabaseKey = "sb_publishable_o073u-pA-DbZMuzNS3lyIg_sUDG8DOM"
}

@Observable
final class AuthService {
    
    static let shared = AuthService()
    
    private let auth = SupabaseClient(supabaseURL: URL(string: Secrets.supabaseURL)!, supabaseKey: Secrets.supabaseKey).auth
    
    var currentUser: Supabase.Session?
    
    private init() {
        Task {
            do {
                currentUser = try await auth.session
            } catch {
                print(error.localizedDescription)
            }
        }
    }
    
    func registerNewUserWithEmail(email: String, password: String) async throws {
        let response = try await auth.signUp(email: email, password: password)
        currentUser = response.session
    }
    
    func signIn(email: String, password: String) async throws {
        let session = try await auth.signIn(email: email, password: password)
        currentUser = session
    }
    
    func signOut() async throws {
        try await auth.signOut()
        currentUser = nil
    }
}

@Observable
final class DatabaseService {
    
    static let shared = DatabaseService()
    
    private let database = SupabaseClient(supabaseURL: URL(string: Secrets.supabaseURL)!, supabaseKey: Secrets.supabaseKey).database
    
    var currentUser: Supabase.Session?
    
    private init() {
        
    }
    
    func createUserInSupabase(_ user: DiscordUser) async throws {
        
    }
}


struct DiscordUser: Codable, Identifiable, Equatable {
    var id: UUID?
    let createdAt: Date
    let username: String
    let displayName: String
    let email: String
    let imageURL: String
    let dob: Date
    var servers: [Int]
    
    enum CodingKeys: String, CodingKey {
        case id = "id"
        case createdAt = "created_at"
        case username = "username"
        case displayName = "display_name"
        case email = "email"
        case imageURL = "image_url"
        case dob = "dob"
        case servers = "servers"
    }
}
