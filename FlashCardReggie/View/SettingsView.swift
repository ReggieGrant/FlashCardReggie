//
//  SettingsView.swift
//  FlashCardReggie
//
//  Created by Reginald Grant on 4/22/26.
//

import SwiftUI

enum Theme: String, CaseIterable {
    case system = "System"
    case light = "Light"
    case dark = "Dark"
}

struct SettingsView: View {
    @AppStorage("shuffleCards") private var shuffleCards: Bool = true
    @AppStorage("CardsPerSession") private var cardsPerSession: Int = 5
    @AppStorage("SETTINGS_APPERANCE_THEME_KEY") private var theme: Theme = .system

    private var currentTheme: ColorScheme? {
        switch theme {
        case .system:
            return nil
        case .light:
            return .light
        case .dark:
            return .dark
        }
    }

    var body: some View {
        Form {
            Section(header: Text("Apperance")) {
                Picker("Theme", selection: $theme) {
                    ForEach(Theme.allCases, id: \.self) { theme in
                        Text(theme.rawValue).tag(theme)
                    }
                }
            }
            Section("Study") {
                Toggle("Shuffle Cards", isOn: $shuffleCards)
                Stepper("Cards Per Session \(cardsPerSession)", value: $cardsPerSession, in: 1...50)
            }
            Section("About") {
                Text("These settings are being persisted using UserDefaults via @AppStorage")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
        .preferredColorScheme(currentTheme)
    }
}



//    #Preview{
//        SettingsView()
//    }
