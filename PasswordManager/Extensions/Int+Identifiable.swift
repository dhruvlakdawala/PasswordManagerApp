//
//  Int+Identifiable.swift
//  PasswordManager
//
//  Created by Dhruv Lakdawala on 07/08/25.
//

import Foundation

// MARK: - Extensions for Sheet Presentation
extension Int: Identifiable {
    public var id: Int { self }
}
