//
//  DeckStore.swift
//  FlashCardReggie
//
//  Created by Reginald Grant on 4/22/26.
//

import Foundation
import Combine

class DeckStore: ObservableObject{
    
    @Published var decks: [Deck] = [
        Deck(name: "Spanish", flashCards: [
            FlashCard(front: "Hola", back: "Hello"),
            FlashCard(front: "Adios", back: "Good Bye"),
            FlashCard(front: "Playa", back: "Beach"),
        ]),
        Deck(name: "Names", flashCards: [
            FlashCard(front: "Reggie", back: "Grant"),
            FlashCard(front: "Quinn", back: "Grant"),
            FlashCard(front: "Elijah", back: "Grant"),
            ]),
    
]
}
