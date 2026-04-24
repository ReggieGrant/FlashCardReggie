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
    
    var body: some View {
       
        List{
            Text("Cards Per Session \(cardsPerSession)")
            Stepper("Cards per session \(cardsPerSession)", value: $cardsPerSession, in: 1...50)
            
            Section("Cards"){
                
                ForEach(store.decks){ deck in
                    NavigationLink{
                        // Here goes the info or detail view for this specific deck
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
                }
        }
        
    }




