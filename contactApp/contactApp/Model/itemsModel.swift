//
//  itemsModel.swift
//  contactApp
//
//  Created by Ashraf alsalman on 11/03/2026.
//

import Foundation

struct Contact:Identifiable,Codable{
    let id : UUID
    var firstName : String
    var lastName : String
    var phoneNumber  : String
    var email : String
    
    init(id: UUID = UUID(), firstName: String, lastName: String, phoneNumber: String, email: String) {
            self.id = id
            self.firstName = firstName
            self.lastName = lastName
            self.phoneNumber = phoneNumber
            self.email = email
        }
    
}
