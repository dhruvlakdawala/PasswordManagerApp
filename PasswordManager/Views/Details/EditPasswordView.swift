//
//  EditPasswordView.swift
//  PasswordManager
//
//  Created by Dhruv Lakdawala on 07/08/25.
//

import SwiftUI

// MARK: - Edit Password View
struct EditPasswordView: View {
    @Environment(\.dismiss) private var dismiss // Used to dismiss the view
    @State private var accountName: String // Stores the current account name
    @State private var username: String // Stores the current username/email
    @State private var password: String // Stores the current password
    @State private var showPassword = false // Toggle for showing/hiding password (not used yet)
    
    let originalPassword: PasswordItem // The original password item to be edited
    @ObservedObject var repository: PasswordRepository // Reference to the password repository
    let passwordIndex: Int // Index of the password in the repository to be updated
    
    @State private var accountNameError: String? // Validation error for account name
    @State private var usernameError: String? // Validation error for username
    @State private var passwordError: String? // Validation error for password
    
    // Custom initializer to populate state with existing password data
    init(password: PasswordItem, repository: PasswordRepository, passwordIndex: Int) {
        self.originalPassword = password
        self.repository = repository
        self.passwordIndex = passwordIndex
        
        _accountName = State(initialValue: password.accountType)
        _username = State(initialValue: password.username)
        _password = State(initialValue: password.password)
    }
    
    var body: some View {
        VStack(spacing: 22) {
            // Account Name Field
            VStack(alignment: .leading) {
                TextField("Account Name", text: $accountName)
                    .padding(.horizontal, 12)
                    .frame(height: 44)
                    .font(.custom("Roboto-Medium", size: 13))
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.gray.opacity(0.5), lineWidth: 1) // Gray border
                    )
                if let error = accountNameError {
                    Text(error)
                        .font(.caption)
                        .foregroundColor(.red) // Show error in red
                }
            }
            
            // Username/Email Field
            VStack(alignment: .leading) {
                TextField("Username/ Email", text: $username)
                    .padding(.horizontal, 12)
                    .frame(height: 44)
                    .font(.custom("Roboto-Medium", size: 13))
                    .autocapitalization(.none) // Prevent auto-capitalization
                    .keyboardType(.emailAddress) // Email-style keyboard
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
            
            // Update Account Button
            Button("Update Account") {
                updatePassword() // Attempt to update password
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
            .background(isFormValid ? Color.black : Color.gray) // Button enabled/disabled color
            .foregroundColor(.white)
            .cornerRadius(15)
            .disabled(!isFormValid) // Disable button if form is invalid
        }
        .padding(.horizontal, 20) // Add horizontal padding to entire VStack
    }
    
    // Computed property to validate overall form state
    private var isFormValid: Bool {
        !accountName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !username.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !password.isEmpty &&
        accountNameError == nil &&
        usernameError == nil &&
        passwordError == nil
    }
    
    // Validates inputs and updates password in repository
    private func updatePassword() {
        validateInputs() // Run validations
        
        if isFormValid {
            let updatedPassword = PasswordItem(
                accountType: accountName.trimmingCharacters(in: .whitespacesAndNewlines),
                username: username.trimmingCharacters(in: .whitespacesAndNewlines),
                password: password
            )
            
            repository.updatePassword(at: passwordIndex, with: updatedPassword) // Save updated item
            dismiss() // Dismiss view
        }
    }
    
    // Sets error messages by validating input fields
    private func validateInputs() {
        accountNameError = InputValidator.validateAccountName(accountName)
        usernameError = InputValidator.validateUsername(username)
        passwordError = InputValidator.validatePassword(password)
    }
}

