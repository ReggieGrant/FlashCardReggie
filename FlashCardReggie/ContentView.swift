//
//  ContentView.swift
//  FlashCardReggie
//
//  Created by Reginald Grant on 4/22/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            DeckListView()
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(DeckStore())
}
