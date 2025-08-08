//
//  AddPasswordView.swift
//  PasswordManager
//
//  Created by Dhruv Lakdawala on 07/08/25.
//

import SwiftUI

// MARK: - Add Password View
struct AddPasswordView: View {
    @Environment(\.dismiss) private var dismiss // Environment variable to dismiss the view
    @ObservedObject var repository: PasswordRepository // Repository to store new password item
    
    @State private var accountName = "" // User input for account name
    @State private var username = "" // User input for username/email
    @State private var password = "" // User input for password
    @State private var showPassword = false // Toggle to show/hide password (currently unused)
    
    @State private var accountNameError: String? // Error message for account name
    @State private var usernameError: String? // Error message for username
    @State private var passwordError: String? // Error message for password
    
    var body: some View {
        VStack(spacing: 22) {
            // Account Name Field
            VStack(alignment: .leading) {
                TextField("Account Name", text: $accountName)
                    .padding(.horizontal, 12)
                    .frame(height: 44)
                    .font(.custom("Roboto-Medium", size: 13)) // Custom font
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.gray.opacity(0.5), lineWidth: 1) // Light gray border
                    )
                if let error = accountNameError {
                    Text(error)
                        .font(.caption)
                        .foregroundColor(.red) // Show validation error in red
                }
            }
            
            // Username / Email Field
            VStack(alignment: .leading) {
                TextField("Username/ Email", text: $username)
                    .padding(.horizontal, 12)
                    .frame(height: 44)
                    .font(.custom("Roboto-Medium", size: 13))
                    .autocapitalization(.none) // Disable auto-capitalization
                    .keyboardType(.emailAddress) // Show email keyboard
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.gray.opacity(0.5), lineWidth: 1)
                    )
                if let error = usernameError {
                    Text(error)
                        .font(.caption)
                        .foregroundColor(.red)
                }
            }
            
            // Password Field
            VStack(alignment: .leading) {
                HStack {
                    SecureField("Password", text: $password)
                        .padding(.horizontal, 12)
                        .frame(height: 44)
                        .font(.custom("Roboto-Medium", size: 13))
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.gray.opacity(0.5), lineWidth: 1)
                        )
                }
                if let error = passwordError {
                    Text(error)
                        .font(.caption)
                        .foregroundColor(.red)
                }
            }
            
            // Add New Account Button
            Button("Add New Account") {
                addPassword() // Trigger adding the new password
            }
            .frame(maxWidth: .infinity)
            .frame(height: 30)
            .font(.custom("Poppins-Bold", size: 16)) // Button font
            .padding(.vertical, 8)
            .background(isFormValid ? Color.black : Color.gray) // Button enabled/disabled color
            .foregroundColor(.white)
            .cornerRadius(20)
            .disabled(!isFormValid) // Disable if form is invalid
        }
        .padding(.horizontal, 20) // Horizontal padding for the form
    }
    
    // Check if the form is valid and error-free
    private var isFormValid: Bool {
        !accountName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !username.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !password.isEmpty &&
        accountNameError == nil &&
        usernameError == nil &&
        passwordError == nil
    }
    
    // Create a new PasswordItem and add it to the repository
    private func addPassword() {
        validateInputs() // Validate inputs first
        
        if isFormValid {
            let newPassword = PasswordItem(
                accountType: accountName.trimmingCharacters(in: .whitespacesAndNewlines),
                username: username.trimmingCharacters(in: .whitespacesAndNewlines),
                password: password
            )
            
            repository.addPassword(newPassword) // Add to repository
            dismiss() // Dismiss the view after saving
        }
    }
    
    // Validate all input fields and assign error messages
    private func validateInputs() {
        accountNameError = InputValidator.validateAccountName(accountName)
        usernameError = InputValidator.validateUsername(username)
        passwordError = InputValidator.validatePassword(password)
    }
}

