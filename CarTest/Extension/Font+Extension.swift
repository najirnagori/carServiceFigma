//
//  Font+Extension.swift
//  CarTest
//
//  Created by Mohd Zuber Rehmani on 02/09/25.
//

import SwiftUI

extension Font {
    enum LatoFont {
        case black
        case blackItalic
        case bold
        case boldItalic
        case hairline
        case hairlineItalic
        case italic
        case light
        case lightItalic
        case regular
        
        var value: String {
            switch self {
            case .black:
                return "Lato-Black"
            case .blackItalic:
                return "Lato-BlackItalic"
            case .bold:
                return "Lato-Bold"
            case .boldItalic:
                return "Lato-BoldItalic"
            case .hairline:
                return "Lato-Hairline"
            case .hairlineItalic:
                return "Lato-HairlineItalic"
            case .light:
                return "Lato-Light"
            case .lightItalic:
                return "Lato-LightItalic"
            case .regular:
                return "Lato-Regular"
            case .italic:
                return "Lato-Italic"
            }
        }
    }
    
    
    
    static func latoFont(_ type: LatoFont, size: CGFloat = 18) -> Font {
        return .custom(type.value, size: size)
    }
}
