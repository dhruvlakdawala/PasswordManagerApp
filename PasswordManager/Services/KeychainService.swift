//
//  KeychainService.swift
//  PasswordManager
//
//  Created by Dhruv Lakdawala on 07/08/25.
//

import Foundation
import Security

/// A utility class for securely storing and retrieving data using the iOS Keychain.
/// Used primarily to store the encryption key used by `EncryptionService`.
class KeychainService {
    
    /// Saves data to the Keychain with the given key.
    /// If a value already exists for that key, it will be replaced.
    /// - Parameters:
    ///   - data: The data to store (e.g., encryption key).
    ///   - key: A unique identifier for the item.
    func setData(_ data: Data, for key: String) {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,  // Store as a generic password
            kSecAttrAccount as String: key,                 // Use key as the account identifier
            kSecValueData as String: data                   // Data to store
        ]
        
        // Remove existing item if it exists to prevent duplicates
        SecItemDelete(query as CFDictionary)
        
        // Add new item to the Keychain
        SecItemAdd(query as CFDictionary, nil)
    }
    
    /// Retrieves data from the Keychain associated with the given key.
    /// - Parameter key: The unique key used to store the data.
    /// - Returns: The stored `Data` if found, or `nil` if not.
    func getData(for key: String) -> Data? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,  // Look in generic password items
            kSecAttrAccount as String: key,                 // Match by key
            kSecReturnData as String: true                  // Ask for the data to be returned
        ]
        
        var result: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &result)
        
        if status == errSecSuccess {
            return result as? Data
        }
        
        return nil
    }
}

