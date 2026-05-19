//
//  FontManager.swift
//  Calculator
//
//  Create by Alish Kumar on 19/05/26.
//

import SwiftUI


enum TypefaceOne {
    case regular
    
    func font(size: CGFloat) -> Font {
        switch self {
        case .regular:
            return .custom("Poppins-SemiBold", size: size)
        }
    }
}
