//
//  Colors.swift
//  Calculator
//
//  Create by Alish Kumar on 19/05/26.
//

import SwiftUI


extension Color {
    static let background: Color = Color.dynamic(light: 0xF3F0EA, dark: 0x171A1C)
    static let label: Color = Color.dynamic(light: 0x202322, dark: 0xF1EEE7)
    static let calculatorSurface: Color = Color.dynamic(light: 0xE5DED2, dark: 0x24282A)
    static let calculatorSurfacePressed: Color = Color.dynamic(light: 0xD7C7A4, dark: 0x7B642F)
    static let displaySurface: Color = Color.dynamic(light: 0xDDE4D4, dark: 0x232D28)
    static let brassAccent: Color = Color.dynamic(light: 0xA77D2D, dark: 0xD8B15D)
    static let functionAccent: Color = Color.dynamic(light: 0x42685A, dark: 0x8EB6A6)
    static let displayStripe: Color = Color.dynamic(light: 0x6F7B64, dark: 0xA7B99C)
    static let solarCell: Color = Color.dynamic(light: 0x3D3424, dark: 0xD6C89C)
    
    private static func dynamic(light: UInt32, dark: UInt32) -> Color {
        Color(UIColor { traitCollection in
            UIColor(hex: traitCollection.userInterfaceStyle == .dark ? dark : light)
        })
    }
}

private extension UIColor {
    convenience init(hex: UInt32) {
        let red = CGFloat((hex >> 16) & 0xFF) / 255
        let green = CGFloat((hex >> 8) & 0xFF) / 255
        let blue = CGFloat(hex & 0xFF) / 255
        
        self.init(red: red, green: green, blue: blue, alpha: 1)
    }
}
