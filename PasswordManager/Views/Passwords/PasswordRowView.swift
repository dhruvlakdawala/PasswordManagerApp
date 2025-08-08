//
//  PasswordRowView.swift
//  PasswordManager
//
//  Created by Dhruv Lakdawala on 07/08/25.
//

import SwiftUI

// MARK: - Password Row View
struct PasswordRowView: View {
    // Represents a single password item
    let password: PasswordItem
    
    // Action triggered when the row is tapped
    let onTap: () -> Void
    
    var body: some View {
        // Entire row is tappable
        Button(action: onTap) {
            HStack(spacing: 16) {
                
                // Display account type (e.g., Google, Facebook)
                Text(password.accountType)
                    .font(.headline)
                    .font(.custom("SFPRODISPLAYMEDIUM", size: 20)) // Custom font
                    .foregroundColor(.primary)
                    .lineLimit(1)
                
                // Show masked password
                Text("******")
                    .font(.system(.body, design: .monospaced)) // Monospaced font for security style
                    .foregroundColor(.secondary)
                
                Spacer()
                
                // Chevron to indicate this row is navigable
                Image(systemName: "chevron.right")
                    .font(.system(size: 14))
                    .foregroundColor(.black)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 18)
            .background(Color(.systemBackground)) // Light/dark mode aware
            .cornerRadius(50)
            .shadow(color: Color.black.opacity(0.05), radius: 2, x: 0, y: 1)
        }
        .buttonStyle(PlainButtonStyle()) // Removes default button styling
    }
    
    // Optional helper to provide an icon for each account type (currently unused)
    private func iconForAccount(_ accountType: String) -> String {
        switch accountType.lowercased() {
        case "google", "gmail": return "g.circle"
        case "facebook": return "f.circle"
        case "twitter": return "bird"
        case "instagram": return "camera.circle"
        case "linkedin": return "l.circle"
        default: return "person.circle"
        }
    }
}

