//
//  ListViewModel.swift
//  contactApp
//
//  Created by Ashraf alsalman on 11/03/2026.
//

import Foundation

class ListViewModel:ObservableObject{
    
    let defalut = UserDefaults.standard
    
    @Published var contacts : [Contact] = []{
        didSet{
            saveItem()
        }
    }
    
    init(){
        getItems()
    }
    
    func getItems(){
        if let data = defalut.data(forKey: "itemsList"){
            if let savedData = try? JSONDecoder().decode([Contact].self, from: data){
                self.contacts = savedData
            }
        }
        
    }
    
    func saveItem(){
        if let encodedData = try? JSONEncoder().encode(contacts){
            defalut.set(encodedData, forKey: "itemsList")
        }
    }
    
    func updateExistingContact(id: UUID, fName: String, lName: String, phone: String, mail: String) {
        
        let updated = Contact(id: id, firstName: fName, lastName: lName, phoneNumber: phone, email: mail)
        if let index = contacts.firstIndex(where: { $0.id == id }) {
            contacts[index] = updated
        }
    }
    
    func deleteContact(at offsets: IndexSet) {
        contacts.remove(atOffsets: offsets)
    }
    
    func addContact(newContact:Contact){
        contacts.append(newContact)
    }
    
    
    
    
}
