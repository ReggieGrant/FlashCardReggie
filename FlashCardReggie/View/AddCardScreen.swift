//
//  AddCardScreen.swift
//  FlashCardReggie
//
//  Created by Reginald Grant on 4/28/26.
//

import SwiftUI

struct AddCardView: View {
    @EnvironmentObject var store: DeckStore
    @Environment(\.dismiss) private var dismiss

    let deckID: UUID

    @State private var front = ""
    @State private var back = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("Front") {
                    TextField("Question / term", text: $front)
                }
                Section("Back") {
                    TextField("Answer / definition", text: $back)
                }
            }
            .navigationTitle("New Card")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Add") {
                        let f = front.trimmingCharacters(in: .whitespacesAndNewlines)
                        let b = back.trimmingCharacters(in: .whitespacesAndNewlines)
                        guard !f.isEmpty, !b.isEmpty else { return }

                        store.addCard(to: deckID, front: f, back: b)
                        dismiss()
                    }
                    .disabled(front.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ||
                              back.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
    }
}
