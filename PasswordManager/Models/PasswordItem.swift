//
//  PasswordItem.swift
//  PasswordManager
//
//  Created by Dhruv Lakdawala on 07/08/25.
//

import Foundation

/// A model representing a password entry used within the app.
struct PasswordItem: Identifiable {
    
    /// A unique identifier for each password item (used by SwiftUI).
    let id = UUID()
    
    /// The type of account (e.g., "Gmail", "Facebook").
    var accountType: String
    
    /// The username or email associated with the account.
    var username: String
    
    /// The decrypted password stored in plain text (for display or editing).
    var password: String
    
    /// The date when this password entry was created.
    var createdDate: Date
    
    /// The date when this password entry was last modified.
    var modifiedDate: Date
    
    /// Initializes a new PasswordItem with required details.
    /// - Parameters:
    ///   - accountType: The name/type of the account.
    ///   - username: The username/email associated with the account.
    ///   - password: The plain text password.
    init(accountType: String, username: String, password: String) {
        self.accountType = accountType
        self.username = username
        self.password = password
        self.createdDate = Date()      // Automatically set to current date
        self.modifiedDate = Date()     // Automatically set to current date
    }
}


