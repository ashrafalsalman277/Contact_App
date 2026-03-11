//
//  ContactDetails.swift
//  contactApp
//
//  Created by Ashraf alsalman on 11/03/2026.
//

import SwiftUI

struct ContactDetails: View {
    
    @EnvironmentObject var viewModel:ListViewModel
    
    @State private var isEditing = false
    @State private var editedFirstName: String = ""
    @State private var editedLastName: String = ""
    @State private var editedPhone: String = ""
    @State private var editedEmail: String = ""
    let contact:Contact
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                ZStack {
                    Circle()
                        .fill(Color.blue.gradient)
                        .frame(width: 100, height: 100)
                    Text(contact.firstName.prefix(1).uppercased())
                        .font(.system(size: 40, weight: .bold))
                        .foregroundColor(.white)
                }
                .padding(.top, 20)
                
                if isEditing{
                    HStack {
                        TextField("First Name", text: $editedFirstName)
                        TextField("Last Name", text: $editedLastName)
                    }
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal)
                }
                else{
                    Text("\(contact.firstName) \(contact.lastName)")
                        .font(.title)
                        .bold()
                }
                
                
                VStack(spacing: 15) {
                    if isEditing{
                        TextField("Phone", text: $editedPhone)
                            .textFieldStyle(.roundedBorder)
                            .keyboardType(.phonePad)
                        TextField("Email", text: $editedEmail)
                            .textFieldStyle(.roundedBorder)
                            .keyboardType(.emailAddress)
                    }
                    else{
                        InfoRow(label: "Phone", value: contact.phoneNumber, icon: "phone.fill")
                        InfoRow(label: "Email", value: contact.email, icon: "envelope.fill")
                    }
                    
                }
                .padding(.all)
                .background(Color(.secondarySystemBackground))
                .cornerRadius(12)
                .padding(.horizontal)
                
                Button(action: {
                    withAnimation {
                        if isEditing {
                            viewModel.updateExistingContact(id: contact.id, fName: editedFirstName, lName: editedLastName, phone: editedPhone, mail: editedEmail)
                        }
                        isEditing.toggle()
                    }
                }) {
                    Text(isEditing ? "Done" : "Edit")
                        .fontWeight(.bold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(isEditing ? Color.green : Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                .padding(.horizontal)
            }
        }
        .navigationTitle("Details")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            editedFirstName = contact.firstName
            editedLastName = contact.lastName
            editedPhone = contact.phoneNumber
            editedEmail = contact.email
        }
    }
}
#Preview {
    ContactDetails(contact: Contact(firstName: "Ashraf", lastName: "Salman", phoneNumber: "0797927771", email: "Ashraf@gmail.com"))
}
