//
//  DeckStore.swift
//  FlashCardReggie
//
//  Created by Reginald Grant on 4/22/26.
//

import Foundation
import Combine

class DeckStore: ObservableObject {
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

    func deck(for deckID: UUID) -> Deck? {
        decks.first { $0.id == deckID }
    }

    func addDeck(name: String) {
        decks.append(Deck(name: name, flashCards: []))
    }

    func addCard(to deckID: UUID, front: String, back: String) {
        guard let index = decks.firstIndex(where: { $0.id == deckID }) else { return }
        decks[index].flashCards.append(FlashCard(front: front, back: back))
    }

    func deleteCard(in deckID: UUID, at offsets: IndexSet) {
        guard let index = decks.firstIndex(where: { $0.id == deckID }) else { return }
        for offset in offsets.sorted(by: >) {
            decks[index].flashCards.remove(at: offset)
        }
    }
}
