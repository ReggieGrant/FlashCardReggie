//
//  FlashcardModel.swift
//  FlashCardReggie
//
//  Created by Reginald Grant on 4/22/26.
//

import Foundation // <-- Primative Operations and Types

// Model == Custom type == Complex Type

struct FlashCard: Identifiable{
    
    let id:UUID = UUID()
    var front:String
    var back:String
}



struct Deck: Identifiable{
    
    let id:UUID = UUID()
    var name:String
    var flashCards:[FlashCard]
}

