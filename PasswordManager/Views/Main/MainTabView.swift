//
//  MainTabView.swift
//  PasswordManager
//
//  Created by Dhruv Lakdawala on 07/08/25.
//

import SwiftUI

// MARK: - Main Tab View containing all major sections
struct MainTabView: View {
    var body: some View {
        TabView {
            // Add your tabs here. Currently, only the password list view is shown.
            PasswordListView()
        }
    }
}
