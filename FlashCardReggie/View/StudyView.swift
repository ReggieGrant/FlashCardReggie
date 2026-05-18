//
//  StudyView.swift
//  FlashCardReggie
//
//  Created by Reginald Grant on 4/28/26.
//

import SwiftUI

struct StudyView: View {
    let deck: Deck

    @AppStorage("shuffleCards") private var shuffleCards = true
    @AppStorage("cardsPerSession") private var cardsPerSession = 10
    @AppStorage("showBackFirst") private var showBackFirst = false

    @State private var sessionCards: [FlashCard] = []
    @State private var index = 0
    @State private var flipped = false

    var body: some View {
        VStack(spacing: 16) {
            if sessionCards.isEmpty {
                Text("No cards yet.")
                    .foregroundStyle(.secondary)
                Text("Add a card to this deck first.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            } else {
                Text("\(index + 1) / \(sessionCards.count)")
                    .foregroundStyle(.secondary)

                ZStack {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(.thinMaterial)
                        .frame(height: 220)

                    Text(currentText)
                        .font(.title2)
                        .multilineTextAlignment(.center)
                        .padding()
                }
                .onTapGesture { flipped.toggle() }

                HStack(spacing: 16) {
                    Button("Prev") { prev() }
                        .buttonStyle(.bordered)
                        .disabled(index == 0)

                    Button(flipped ? "Show Front" : "Show Back") {
                        flipped.toggle()
                    }
                    .buttonStyle(.borderedProminent)

                    Button("Next") { next() }
                        .buttonStyle(.bordered)
                        .disabled(index >= sessionCards.count - 1)
                }
            }

            Spacer()
        }
        .padding()
        .navigationTitle(deck.name)
        .onAppear { startSession() }
        .onChange(of: cardsPerSession) { startSession() }
        .onChange(of: shuffleCards) { startSession() }
        .onChange(of: showBackFirst) {
            // just reset flip so it feels consistent
            flipped = false
        }
    }

    private var currentText: String {
        guard sessionCards.indices.contains(index) else { return "" }
        let card = sessionCards[index]

        // if showBackFirst, reverse what “flipped” means
        let showingFront = showBackFirst ? flipped : !flipped
        return showingFront ? card.front : card.back
    }

    private func startSession() {
        var cards = deck.flashCards
        guard !cards.isEmpty else {
            sessionCards = []
            index = 0
            flipped = false
            return
        }

        if shuffleCards { cards.shuffle() }
        let limit = min(cardsPerSession, cards.count)
        sessionCards = Array(cards.prefix(limit))

        // clamp index safely
        index = min(index, sessionCards.count - 1)
        flipped = false
    }

    private func next() {
        guard index + 1 < sessionCards.count else { return }
        index += 1
        flipped = false
    }

    private func prev() {
        guard index - 1 >= 0 else { return }
        index -= 1
        flipped = false
    }
}
