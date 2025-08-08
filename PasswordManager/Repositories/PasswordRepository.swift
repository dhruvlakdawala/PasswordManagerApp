//
//  PasswordRepository.swift
//  PasswordManager
//
//  Created by Dhruv Lakdawala on 07/08/25.
//

import Foundation
import CoreData
import Combine

/// Repository class responsible for managing all password-related data.
/// Handles Core Data operations and integrates encryption/decryption.
class PasswordRepository: ObservableObject {
    
    /// The Core Data context for saving and retrieving data.
    private let context: NSManagedObjectContext
    
    /// Singleton encryption service to encrypt/decrypt passwords.
    private let encryptionService = EncryptionService.shared
    
    /// Published list of decrypted password items for use in the UI.
    @Published var passwords: [PasswordItem] = []
    
    /// Initializes the repository with a managed object context and fetches initial data.
    init(context: NSManagedObjectContext) {
        self.context = context
        fetchPasswords()
    }
    
    /// Fetches all password records from Core Data, decrypts them, and populates the `passwords` array.
    func fetchPasswords() {
        let request: NSFetchRequest<PasswordEntity> = PasswordEntity.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \PasswordEntity.modifiedDate, ascending: false)]
        
        do {
            let entities = try context.fetch(request)
            
            // Convert managed objects to plain PasswordItem structs
            passwords = entities.compactMap { entity in
                do {
                    let decryptedPassword = try encryptionService.decrypt(entity.encryptedPassword)
                    var passwordItem = PasswordItem(
                        accountType: entity.accountType,
                        username: entity.username,
                        password: decryptedPassword
                    )
                    passwordItem.createdDate = entity.createdDate
                    passwordItem.modifiedDate = entity.modifiedDate
                    return passwordItem
                } catch {
                    print("Failed to decrypt password: \(error)")
                    return nil
                }
            }
        } catch {
            print("Failed to fetch passwords: \(error)")
        }
    }
    
    /// Adds a new password to the database after encrypting it.
    /// - Parameter passwordItem: The plain text password item to store.
    func addPassword(_ passwordItem: PasswordItem) {
        let entity = PasswordEntity(context: context)
        entity.id = UUID()
        entity.accountType = passwordItem.accountType
        entity.username = passwordItem.username
        entity.createdDate = Date()
        entity.modifiedDate = Date()
        
        do {
            entity.encryptedPassword = try encryptionService.encrypt(passwordItem.password)
            try context.save()
            fetchPasswords() // Refresh UI
        } catch {
            print("Failed to save password: \(error)")
        }
    }
    
    /// Updates an existing password record at the specified index.
    /// - Parameters:
    ///   - index: Index of the item in the published list.
    ///   - updatedItem: The updated password information.
    func updatePassword(at index: Int, with updatedItem: PasswordItem) {
        guard index < passwords.count else { return }
        
        let request: NSFetchRequest<PasswordEntity> = PasswordEntity.fetchRequest()
        
        do {
            let entities = try context.fetch(request)
            
            // Find the matching record based on accountType and username
            if let entity = entities.first(where: {
                $0.accountType == passwords[index].accountType &&
                $0.username == passwords[index].username
            }) {
                entity.accountType = updatedItem.accountType
                entity.username = updatedItem.username
                entity.encryptedPassword = try encryptionService.encrypt(updatedItem.password)
                entity.modifiedDate = Date()
                
                try context.save()
                fetchPasswords()
            }
        } catch {
            print("Failed to update password: \(error)")
        }
    }
    
    /// Deletes a password record at the given index.
    /// - Parameter index: Index in the published list to remove.
    func deletePassword(at index: Int) {
        guard index < passwords.count else { return }
        
        let passwordToDelete = passwords[index]
        let request: NSFetchRequest<PasswordEntity> = PasswordEntity.fetchRequest()
        
        do {
            let entities = try context.fetch(request)
            
            // Find and delete the matching entity
            if let entity = entities.first(where: {
                $0.accountType == passwordToDelete.accountType &&
                $0.username == passwordToDelete.username
            }) {
                context.delete(entity)
                try context.save()
                fetchPasswords()
            }
        } catch {
            print("Failed to delete password: \(error)")
        }
    }
}

