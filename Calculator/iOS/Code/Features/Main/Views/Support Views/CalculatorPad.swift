//
//  CalculatorPad.swift
//  Calculator
//
//  Create by Alish Kumar on 19/05/26.
//

import SwiftUI

struct CalculatorPad: View {
    
    // MARK: - Variables
    @EnvironmentObject var appModel: MainViewModel
    @Environment(\.colorScheme) var colorScheme: ColorScheme
    
    @State var scale: CGFloat = 1
    @State var foregroundColor = Color.white
    
    let animationDuration: TimeInterval = 0.15
    
    var dialPad: DialPad
    var color: Color = .label
    
    
    // MARK: - views
    var body: some View {
        
        RoundedRectangle(cornerRadius: 12)
            .foregroundColor(appModel.currentOperation.rawValue == dialPad.getOperator() && appModel.currentOperation != .unknown ? .calculatorSurfacePressed : .calculatorSurface)
            .overlay(
                Text(dialPad.rawValue)
                    .font(TypefaceOne.regular.font(size: 30))
                    .foregroundColor(color)
            )
            .scaleEffect(scale)
            .onTapGesture {
                
                self.appModel.performAction(for: dialPad)
                withAnimation(.easeInOut(duration: animationDuration)) {
                    scale = 0.95
                }
                
                Timer.scheduledTimer(withTimeInterval: animationDuration, repeats: false) { _ in
                    withAnimation(.default) {
                        scale = 1
                    }
                }
            }
    }
}

struct CalculatorPad_Previews: PreviewProvider {
    static var previews: some View {
        CalculatorPad(dialPad: .one)
            .environmentObject(MainViewModel())
            .frame(width: 70, height: 70)
        
    }
}
