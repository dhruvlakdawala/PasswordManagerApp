//
//  InputValidator.swift
//  PasswordManager
//
//  Created by Apple on 07/08/25.
//

import Foundation

/// A utility struct responsible for validating user input fields like
/// account name, username/email, and password before saving.
struct InputValidator {
    
    /// Validates the account name field.
    /// - Parameter accountName: The account name entered by the user.
    /// - Returns: An error message if invalid; `nil` if valid.
    static func validateAccountName(_ accountName: String) -> String? {
        // Check if the trimmed account name is empty
        if accountName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            return "Account name is required"
        }
        return nil
    }
    
    /// Validates the username or email field.
    /// - Parameter username: The username/email entered by the user.
    /// - Returns: An error message if invalid; `nil` if valid.
    static func validateUsername(_ username: String) -> String? {
        let trimmed = username.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmed.isEmpty {
            return "Username/Email is required"
        }
        return nil
    }
    
    /// Validates the password field.
    /// - Parameter password: The plain text password entered by the user.
    /// - Returns: An error message if invalid; `nil` if valid.
    static func validatePassword(_ password: String) -> String? {
        // Password must not be empty
        if password.isEmpty {
            return "Password is required"
        }
        // Password must meet minimum length requirement
        if password.count < 6 {
            return "Password must be at least 6 characters"
        }
        return nil
    }
}
