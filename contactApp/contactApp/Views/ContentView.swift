//
//  ContentView.swift
//  contactApp
//
//  Created by Ashraf alsalman on 11/03/2026.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var viewModel : ListViewModel
    
    var body: some View {
        NavigationStack {
            if viewModel.contacts.isEmpty{
                NoItemsView()
            }
            else{
        List {
            ForEach(viewModel.contacts) { contact in
                NavigationLink(destination: ContactDetails(contact: contact)) {
                    HStack(spacing: 17) {
                        ZStack {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        colors: [.blue.opacity(0.3), .blue.opacity(0.1)],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 45, height: 45)
                            
                            Text(contact.firstName.prefix(1).uppercased())
                                .font(.headline)
                                .foregroundColor(.blue)
                        }
                        
                        Text("\(contact.firstName) \(contact.lastName)")
                            .font(.body)
                            .fontWeight(.medium)
                    }
                }
            }
            .onDelete(perform: viewModel.deleteContact)
        }
                .listStyle(.insetGrouped)
                .navigationTitle("Contacts")
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        NavigationLink("Add", destination: AddContactView())
                    }
                    
                    ToolbarItem(placement: .topBarLeading) {
                        EditButton()
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(ListViewModel())
}
