//
//  PersistenceController.swift
//  PasswordManager
//
//  Created by Dhruv Lakdawala on 07/08/25.
//

import CoreData

/// A singleton responsible for setting up and managing the Core Data stack.
/// This version defines the Core Data model entirely in code without using a `.xcdatamodeld` file.
class PersistenceController {
    
    /// Shared instance for global access.
    static let shared = PersistenceController()
    
    /// The main Core Data container used to access the context and manage objects.
    var container: NSPersistentContainer
    
    /// Initializes the Core Data stack and defines the model programmatically.
    init() {
        // Create the entity description for PasswordEntity
        let entity = NSEntityDescription()
        entity.name = "PasswordEntity"
        entity.managedObjectClassName = "PasswordEntity"
        
        // Define the 'id' attribute (UUID, required)
        let idAttribute = NSAttributeDescription()
        idAttribute.name = "id"
        idAttribute.attributeType = .UUIDAttributeType
        idAttribute.isOptional = false
        
        // Define the 'accountType' attribute (String, required)
        let accountTypeAttribute = NSAttributeDescription()
        accountTypeAttribute.name = "accountType"
        accountTypeAttribute.attributeType = .stringAttributeType
        accountTypeAttribute.isOptional = false
        
        // Define the 'username' attribute (String, required)
        let usernameAttribute = NSAttributeDescription()
        usernameAttribute.name = "username"
        usernameAttribute.attributeType = .stringAttributeType
        usernameAttribute.isOptional = false
        
        // Define the 'encryptedPassword' attribute (Binary, required)
        let encryptedPasswordAttribute = NSAttributeDescription()
        encryptedPasswordAttribute.name = "encryptedPassword"
        encryptedPasswordAttribute.attributeType = .binaryDataAttributeType
        encryptedPasswordAttribute.isOptional = false
        
        // Define the 'createdDate' attribute (Date, required)
        let createdDateAttribute = NSAttributeDescription()
        createdDateAttribute.name = "createdDate"
        createdDateAttribute.attributeType = .dateAttributeType
        createdDateAttribute.isOptional = false
        
        // Define the 'modifiedDate' attribute (Date, required)
        let modifiedDateAttribute = NSAttributeDescription()
        modifiedDateAttribute.name = "modifiedDate"
        modifiedDateAttribute.attributeType = .dateAttributeType
        modifiedDateAttribute.isOptional = false
        
        // Assign all attributes to the entity
        entity.properties = [
            idAttribute,
            accountTypeAttribute,
            usernameAttribute,
            encryptedPasswordAttribute,
            createdDateAttribute,
            modifiedDateAttribute
        ]
        
        // Create the model and assign the entity to it
        let model = NSManagedObjectModel()
        model.entities = [entity]
        
        // Initialize the persistent container with the in-code model
        container = NSPersistentContainer(name: "PasswordManager", managedObjectModel: model)
        
        // Load the persistent store (SQLite by default)
        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("❌ Core Data failed to load: \(error.localizedDescription)")
            }
        }
    }
}

