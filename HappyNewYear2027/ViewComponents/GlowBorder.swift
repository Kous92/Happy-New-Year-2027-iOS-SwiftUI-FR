//
//  GlowBorder.swift
//  HappyNewYear2027
//
//  Created by Koussaïla Ben Mamar on 18/12/2026.
//

import Foundation
import SwiftUI

struct GlowBorder: ViewModifier {
    var color: Color
    var lineWidth: Int
    
    func body(content: Content) -> some View {
        var newContent = AnyView(content)
        
        for _ in 0 ..< lineWidth {
            newContent = AnyView(newContent.shadow(color: color, radius: 1))
        }
        
        return newContent
    }
}

extension View {
    func glowBorder(color: Color, lineWidth: Int) -> some View {
        self.modifier(GlowBorder(color: color, lineWidth: lineWidth))
    }
}
