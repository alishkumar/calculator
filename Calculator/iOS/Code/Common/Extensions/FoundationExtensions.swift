//
//  FoundationExtensions.swift
//  Calculator
//
//  Create by Alish Kumar on 19/05/26.
//

import UIKit


extension Double {
    func clean(places: Int) -> String {
        if self.truncatingRemainder(dividingBy: 1) == 0 {
            return String(format: "%.0f", self)
        }
        var formatted = String(format: "%.\(places)f", self)
        while formatted.hasSuffix("0") {
            formatted.removeLast()
        }
        if formatted.hasSuffix(".") {
            formatted.removeLast()
        }
        return formatted
    }
}
