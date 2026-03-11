//
//  NoItemsView.swift
//  contactApp
//
//  Created by Ashraf alsalman on 11/03/2026.
//

import SwiftUI

struct NoItemsView: View {
    
    var body: some View {
        VStack(spacing: 20) {
            
            Image(systemName: "person.2.crop.square.stack")
                .font(.system(size: 80))
                .foregroundColor(.blue.opacity(0.6))
            
            VStack(spacing: 10) {
                Text("No Contacts Yet")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text("Your contact list is empty. Start adding your friends and family now!")
                    .font(.body)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
            }
            
            NavigationLink(destination: AddContactView()) {
                Text("Add First Contact")
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .frame(height: 55)
                    .frame(maxWidth: .infinity)
                    .background(Color.blue)
                    .cornerRadius(12)
                    .padding(.horizontal, 50)
                    .shadow(color: .blue.opacity(0.3), radius: 10, x: 0, y: 5)
            }
        }
    }
}
#Preview {
    NoItemsView()
}
