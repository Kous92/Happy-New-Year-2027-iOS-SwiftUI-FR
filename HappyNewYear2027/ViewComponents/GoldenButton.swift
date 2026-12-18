//
//  GoldenButton.swift
//  HappyNewYear2027
//
//  Created by Koussaïla Ben Mamar on 18/12/2026.
//

import SwiftUI

struct GoldenButton: View {
    var body: some View {
        Text("countdown")
            .font(.headline)
            .fontWeight(.medium)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .foregroundStyle(.black)
            .background(Image("GoldFoil"))
            .clipShape(RoundedRectangle(cornerRadius: 50))
            .overlay(
                RoundedRectangle(cornerRadius: 50)
                    .stroke(.black, lineWidth: 1)
            )
            .accessibilityLabel(String(localized: "countdown"))
    }
}

#Preview("GoldenButton") {
    GoldenButton()
        .preferredColorScheme(.dark)
        .environment(\.locale, Locale(identifier: "en"))
}

#Preview("GoldenButton") {
    GoldenButton()
        .preferredColorScheme(.dark)
        .environment(\.locale, Locale(identifier: "fr"))
}

#Preview("GoldenButton") {
    GoldenButton()
        .preferredColorScheme(.dark)
        .environment(\.locale, Locale(identifier: "kab-DZ"))
}
