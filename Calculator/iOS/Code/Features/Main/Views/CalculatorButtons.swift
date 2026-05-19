//
//  CalculatorButtons.swift
//  Calculator
//
//  Create by Alish Kumar on 19/05/26.
//

import SwiftUI

struct CalculatorButtons: View {
    
    // MARK: - Variables
    @EnvironmentObject var appModel: MainViewModel
    
    var stackSpacing: CGFloat = 0
    
    
    // MARK: - Views
    var body: some View {
        
        VStack(alignment: .leading, spacing: stackSpacing - 4) {
            Spacer()
            
            HStack(spacing: stackSpacing) {
                CalculatorPad(dialPad: .clear, color: .functionAccent)
                CalculatorPad(dialPad: .delete, color: .functionAccent)
                CalculatorPad(dialPad: .percentage, color: .functionAccent)
                CalculatorPad(dialPad: .divide, color: .brassAccent)
            }
            
            HStack(spacing: stackSpacing) {
                CalculatorPad(dialPad: .seven)
                CalculatorPad(dialPad: .eight)
                CalculatorPad(dialPad: .nine)
                CalculatorPad(dialPad: .multiply, color: .brassAccent)
            }
            
            HStack(spacing: stackSpacing) {
                CalculatorPad(dialPad: .four)
                CalculatorPad(dialPad: .five)
                CalculatorPad(dialPad: .six)
                CalculatorPad(dialPad: .substract, color: .brassAccent)
            }
            
            HStack(spacing: stackSpacing) {
                CalculatorPad(dialPad: .one)
                CalculatorPad(dialPad: .two)
                CalculatorPad(dialPad: .three)
                CalculatorPad(dialPad: .plus, color: .brassAccent)
            }
            
            HStack(spacing: stackSpacing) {
                CalculatorPad(dialPad: .zero)
                
                HStack(spacing: stackSpacing) {
                    CalculatorPad(dialPad: .decimal)
                    CalculatorPad(dialPad: .equal, color: .brassAccent)
                }
            }
        }
        .environmentObject(appModel)
    }
}

struct CalculatorButtons_Previews: PreviewProvider {
    static var previews: some View {
        
        CalculatorButtons(stackSpacing: 24)
            .frame(height: 360)
            .padding()
            .environmentObject(MainViewModel())
    }
}
