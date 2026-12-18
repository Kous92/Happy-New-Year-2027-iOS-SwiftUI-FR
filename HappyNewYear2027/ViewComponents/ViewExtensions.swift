//
//  ViewExtensions.swift
//  HappyNewYear2027
//
//  Created by Koussaïla Ben Mamar on 18/12/2026.
//

import SwiftUI

extension View {
    func hide(isHidden: Bool) -> some View {
        isHidden ? AnyView(self.hidden()) : AnyView(self)
    }
}

extension Font {
    static func scalableSystem(size: CGFloat, weight: UIFont.Weight = .regular, textStyle: UIFont.TextStyle = .body) -> Font {
        let uiFont = UIFont.systemFont(ofSize: size, weight: weight)
        let metrics = UIFontMetrics(forTextStyle: textStyle)
        return Font(metrics.scaledFont(for: uiFont))
    }
}
