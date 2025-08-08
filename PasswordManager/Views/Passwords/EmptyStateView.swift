//
//  EmptyStateView.swift
//  PasswordManager
//
//  Created by Dhruv Lakdawala on 07/08/25.
//

import SwiftUI

// MARK: - Empty State View
// This view is shown when there are no saved passwords in the list.
struct EmptyStateView: View {
    var body: some View {
        VStack(spacing: 20) {
            // Placeholder image symbolizing empty state
            Image(systemName: "person.crop.circle")
                .resizable()
                .frame(width: 60, height: 60)
                .foregroundColor(.gray)
            
            // Main headline informing user that no data is found
            Text("No account details are found.")
                .font(.title2)
                .fontWeight(.medium)
                .foregroundColor(.primary)
            
            // Subtext encouraging user to take action
            Text("Tap on the + button to add your account details.")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding() // Add spacing around the VStack
    }
}
