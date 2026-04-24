//
//  FlashCardReggieApp.swift
//  FlashCardReggie
//
//  Created by Reginald Grant on 4/22/26.
//

import SwiftUI

@main
struct FlashCardReggieApp: App {
    // This is my view model
    @StateObject private var store = DeckStore()
    
    var body: some Scene {
        WindowGroup {
            NavigationStack{
                
                // This is my view
                DeckListView()
            }
            .environmentObject(store)
        }
    }
}
