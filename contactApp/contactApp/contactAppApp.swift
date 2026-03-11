//
//  contactAppApp.swift
//  contactApp
//
//  Created by Ashraf alsalman on 11/03/2026.
//

import SwiftUI

@main
struct contactAppApp: App {
    @StateObject var listViewModel : ListViewModel = ListViewModel()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .environmentObject(listViewModel)
    }
}
