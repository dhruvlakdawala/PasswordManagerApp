//
//  PasswordListView.swift
//  PasswordManager
//
//  Created by Dhruv Lakdawala on 07/08/25.
//

import SwiftUI

struct PasswordListView: View {
    // Access the Core Data context from the environment
    @Environment(\.managedObjectContext) private var viewContext
    
    // StateObject to observe changes in the repository
    @StateObject private var repository: PasswordRepository
    
    // State variables to manage sheet visibility
    @State private var showingAddSheet = false
    @State private var selectedPasswordIndex: Int?
    
    // Initialize repository with Core Data context
    init() {
        let context = PersistenceController.shared.container.viewContext
        _repository = StateObject(wrappedValue: PasswordRepository(context: context))
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                // Background color
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Show empty state if there are no passwords
                    if repository.passwords.isEmpty {
                        EmptyStateView()
                    } else {
                        // Display passwords in a scrollable list
                        ScrollView {
                            LazyVStack(spacing: 12) {
                                ForEach(Array(repository.passwords.enumerated()), id: \.element.id) { index, password in
                                    PasswordRowView(password: password) {
                                        // Set index when a password is tapped
                                        selectedPasswordIndex = index
                                    }
                                    .padding(.horizontal, 16)
                                }
                            }
                            .padding(.top, 20)
                        }
                    }
                    Spacer()
                }
                
                // Floating add button in bottom-right corner
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        Button(action: {
                            showingAddSheet = true
                        }) {
                            Image(systemName: "plus")
                                .font(.title2)
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                                .frame(width: 56, height: 56)
                                .background(Color.blue)
                                .cornerRadius(10)
                        }
                        .padding(.trailing, 24)
                        .padding(.bottom, 34)
                    }
                }
            }
            .navigationTitle("Password Manager")
            .navigationBarTitleDisplayMode(.large)
        }
        // Show sheet to add a new password
        .sheet(isPresented: $showingAddSheet) {
            AddPasswordView(repository: repository)
                .presentationDetents([.fraction(0.5)]) // Half-screen sheet
                .presentationDragIndicator(.visible)
        }
        // Show detail sheet for selected password
        .sheet(item: Binding<Int?>(
            get: { selectedPasswordIndex },
            set: { selectedPasswordIndex = $0 }
        )) { index in
            PasswordDetailView(
                password: repository.passwords[index],
                repository: repository,
                passwordIndex: index
            )
            .presentationDetents([.fraction(0.5)])
            .presentationDragIndicator(.visible)
        }
    }
}
