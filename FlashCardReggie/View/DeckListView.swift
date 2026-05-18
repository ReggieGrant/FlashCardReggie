//
//  DeckListView.swift
//  FlashCardReggie
//
//  Created by Reginald Grant on 4/22/26.
//

import SwiftUI

struct DeckListView:View {
    
    @EnvironmentObject var store: DeckStore
    @AppStorage("CardsPerSession") var cardsPerSession: Int = 5
    @State private var showingAddDeck = false
    
    var body: some View {
       
        List{
            Text("Cards Per Session \(cardsPerSession)")
            Stepper("Cards per session \(cardsPerSession)", value: $cardsPerSession, in: 1...50)
            
            Section("Cards"){
                
                ForEach(store.decks){ deck in
                    NavigationLink{
                        DeckDetailView(deckID: deck.id)
                    } label:{
                        VStack{
                            Text(deck.name)
                            Text("\(deck.flashCards.count) inside")
                        }
                    }
                    
                }
            }
            }.navigationTitle("List Of Decks")
                .toolbar{
                    ToolbarItem(placement: .topBarLeading) {
                        NavigationLink{
                            SettingsView()
                        } label: {
                            Image(systemName:"gear")
                        }
                    }
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            showingAddDeck = true
                        } label: {
                            Image(systemName: "plus")
                        }
                    }
                }
                .sheet(isPresented: $showingAddDeck) {
                    AddDeckView()
                }
        }
        
    }



