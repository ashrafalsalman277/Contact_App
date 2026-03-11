//
//  AddView.swift
//  contactApp
//
//  Created by Ashraf alsalman on 11/03/2026.
//

import SwiftUI

struct AddContactView: View {

    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var viewModel : ListViewModel
    
    @State var firstName : String = ""
    @State var lastName : String = ""
    @State var email : String = ""
    @State var phoneNumber : String = ""
    
    var body: some View{
        NavigationStack{
            Form{
                Section(header: Text("Main Information")) {
                    TextField("First Name", text: $firstName)
                    TextField("Last Name (Optional)", text: $lastName)
                }
                Section(header: Text("Contact Details")) {
                    TextField("Phone Number",text: $phoneNumber)
                        .keyboardType(.phonePad)
                    TextField("Email (Optional)", text: $email)
                        .keyboardType(.emailAddress)
                }
                
                    Button {
                        viewModel.addContact(newContact: Contact(firstName: firstName, lastName: lastName, phoneNumber: phoneNumber, email: email))
                        dismiss()
                    }
                    label: {
                        Text("Save Conatct".uppercased())
                            .foregroundColor(.white)
                            .font(.headline)
                            .frame(height:55)
                            .frame(maxWidth: .infinity)
                            .background(Color.accentColor)
                            .cornerRadius(15)
                    
                }
                    .listRowBackground(Color.clear)
                    .disabled(firstName.isEmpty || phoneNumber.isEmpty)
            }
            .navigationTitle("New Contact")
            .navigationBarTitleDisplayMode(.inline)
            
            }
        }
    
}
    
    
#Preview {
    AddContactView()
}
