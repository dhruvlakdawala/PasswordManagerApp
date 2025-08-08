//
//  DetailRowView.swift
//  PasswordManager
//
//  Created by Dhruv Lakdawala on 07/08/25.
//

import SwiftUI

// MARK: - Reusable Detail Row View
struct DetailRowView: View {
    let title: String     // Label (e.g., "Username", "Account Type")
    let value: String     // Actual value (e.g., "john.doe@example.com")
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            
            // MARK: Label Title
            Text(title)
                .font(.custom("Roboto-Medium", size: 11)) // Small, descriptive font
                .foregroundColor(.secondary)              // Dimmed color for label
            
            // MARK: Displayed Value
            Text(value)
                .font(.custom("Poppins-SemiBold", size: 16)) // Emphasized value
                .foregroundColor(.primary)                   // Default text color
        }
    }
}

