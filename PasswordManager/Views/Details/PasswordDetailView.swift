//
//  PasswordDetailView.swift
//  PasswordManager
//
//  Created by Dhruv Lakdawala on 07/08/25.
//

import SwiftUI

// MARK: - Password Detail View
struct PasswordDetailView: View {
    @Environment(\.dismiss) private var dismiss // Used to dismiss the sheet
    let password: PasswordItem // The password to display
    @ObservedObject var repository: PasswordRepository // The password repository to update or delete
    let passwordIndex: Int // Index of the password in the list
    
    @State private var showPassword = false // Toggle password visibility
    @State private var showDeleteAlert = false // Show alert before deletion
    @State private var showEditSheet = false // Toggle edit sheet
    
    var body: some View {
        NavigationView {
            VStack(alignment: .leading, spacing: 24) {
                
                // MARK: Header
                VStack(alignment: .leading, spacing: 4) {
                    Text("Account Details")
                        .font(.title2)
                        .font(.custom("SFPRODISPLAYBOLD", size: 19))
                        .fontWeight(.semibold)
                        .foregroundColor(.blue)
                }
                .padding(.top)
                
                // MARK: Account Type Field
                DetailRowView(
                    title: "Account Type",
                    value: password.accountType
                )
                
                // MARK: Username Field
                DetailRowView(
                    title: "Username/ Email",
                    value: password.username
                )
                
                // MARK: Password Field with Show/Hide Toggle
                VStack(alignment: .leading, spacing: 8) {
                    Text("Password")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    HStack {
                        Text(showPassword ? password.password : "••••••••")
                            .font(.system(.body, design: .monospaced))
                            .foregroundColor(.primary)
                        
                        Spacer()
                        
                        Button(action: {
                            showPassword.toggle()
                        }) {
                            Image(systemName: showPassword ? "eye.slash" : "eye")
                                .foregroundColor(.blue)
                        }
                    }
                    .padding(.bottom, 4)
                }
                
                Spacer()
                
                // MARK: Edit & Delete Buttons
                HStack(spacing: 16) {
                    // Edit button opens the edit sheet
                    Button("Edit") {
                        showEditSheet = true
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(Color.black)
                    .foregroundColor(.white)
                    .cornerRadius(15)
                    
                    // Delete button shows confirmation alert
                    Button("Delete") {
                        showDeleteAlert = true
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(Color.red)
                    .foregroundColor(.white)
                    .cornerRadius(15)
                }
                .padding(.bottom)
            }
            .padding(.horizontal, 20)
            .navigationBarHidden(true)
        }
        
        // MARK: Delete Confirmation Alert
        .alert("Delete Password", isPresented: $showDeleteAlert) {
            Button("Delete", role: .destructive) {
                repository.deletePassword(at: passwordIndex)
                dismiss()
            }
            Button("Cancel", role: .cancel) { }
        } message: {
            Text("Are you sure you want to delete this password? This action cannot be undone.")
        }
        
        // MARK: Edit Password Sheet
        .sheet(isPresented: $showEditSheet) {
            EditPasswordView(
                password: password,
                repository: repository,
                passwordIndex: passwordIndex
            )
            .presentationDetents([.fraction(0.5)])
            .presentationDragIndicator(.visible)
        }
    }
}

