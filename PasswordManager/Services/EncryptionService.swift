//
//  EncryptionService.swift
//  PasswordManager
//
//  Created by Dhruv Lakdawala on 07/08/25.
//

import Foundation
import CryptoKit

/// A singleton service responsible for encrypting and decrypting password strings using AES-GCM.
/// The encryption key is securely stored and retrieved from the device's Keychain.
class EncryptionService {
    
    /// Shared singleton instance.
    static let shared = EncryptionService()
    
    /// Keychain service used to persist the symmetric encryption key securely.
    private let keychain = KeychainService()
    
    /// Private initializer to enforce singleton usage.
    private init() {}
    
    /// Retrieves the symmetric encryption key.
    /// If it doesn’t exist, a new one is generated and stored in the keychain.
    /// - Returns: A `SymmetricKey` for AES encryption.
    private func getEncryptionKey() throws -> SymmetricKey {
        // Attempt to retrieve the key from the keychain
        if let keyData = keychain.getData(for: "encryption_key") {
            return SymmetricKey(data: keyData)
        } else {
            // Generate a new 256-bit key
            let key = SymmetricKey(size: .bits256)
            // Convert key to Data and store it
            let keyData = key.withUnsafeBytes { Data($0) }
            keychain.setData(keyData, for: "encryption_key")
            return key
        }
    }
    
    /// Encrypts a plaintext string using AES-GCM.
    /// - Parameter plaintext: The password string to encrypt.
    /// - Returns: The encrypted data (`ciphertext`) including the nonce and tag.
    func encrypt(_ plaintext: String) throws -> Data {
        let key = try getEncryptionKey()
        let data = Data(plaintext.utf8)
        // Encrypt the data and return the combined result (nonce + ciphertext + tag)
        let sealedBox = try AES.GCM.seal(data, using: key)
        return sealedBox.combined!
    }
    
    /// Decrypts AES-GCM encrypted data back into a plaintext string.
    /// - Parameter ciphertext: The encrypted data to decrypt.
    /// - Returns: The decrypted string.
    func decrypt(_ ciphertext: Data) throws -> String {
        let key = try getEncryptionKey()
        // Reconstruct the sealed box from combined data
        let sealedBox = try AES.GCM.SealedBox(combined: ciphertext)
        let decryptedData = try AES.GCM.open(sealedBox, using: key)
        return String(data: decryptedData, encoding: .utf8) ?? ""
    }
}

