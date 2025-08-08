//
//  PasswordEntity.swift
//  PasswordManager
//
//  Created by Dhruv Lakdawala on 07/08/25.
//

import Foundation
import CoreData

import Foundation
import CoreData

/// A Core Data managed object representing a stored password record.
/// This object stores encrypted password data and is persisted in the local database.
@objc(PasswordEntity)
public class PasswordEntity: NSManagedObject {
    
    /// Unique identifier for the password record.
    @NSManaged public var id: UUID
    
    /// The type of account (e.g., "Gmail", "Facebook").
    @NSManaged public var accountType: String
    
    /// The username or email associated with the account.
    @NSManaged public var username: String
    
    /// The password data, stored in encrypted binary form.
    @NSManaged public var encryptedPassword: Data
    
    /// The date when this record was first created.
    @NSManaged public var createdDate: Date
    
    /// The date when this record was last modified.
    @NSManaged public var modifiedDate: Date
}

extension PasswordEntity: Identifiable {
    
    /// A helper method to create a typed fetch request for `PasswordEntity`.
    /// Used when querying the Core Data store.
    @nonobjc public class func fetchRequest() -> NSFetchRequest<PasswordEntity> {
        return NSFetchRequest<PasswordEntity>(entityName: "PasswordEntity")
    }
}


