//
//  DisplayShape.swift
//  Calculator
//
//  Create by Alish Kumar on 19/05/26.
//

import SwiftUI


// Custom Shape to Render the Display Shape
struct DisplayShape: Shape {
    
    func path(in rect: CGRect) -> Path {
        
        // Center X & Center Y Points to enable us to draw the Paths
        let cX: CGFloat = rect.midX
        let cY: CGFloat = rect.midY
        
        var path = Path()
        
        path.move(to: CGPoint(x: 0, y: cY * 2))
        path.addLine(to: CGPoint(x: cX * 2, y: cY * 2))
        path.addLine(to: CGPoint(x: cX * 2, y: 0))
        path.addLine(to: CGPoint(x: cX / 3 , y: 0))
        
        path.addLine(to: CGPoint(x: 0, y: cY * 0.5))
        
        path.closeSubpath()
        
        return path
    }
}

struct DisplayShape_Previews: PreviewProvider {
    static var previews: some View {
        DisplayShape()
            .stroke(lineWidth: 2)
            .padding(4)
            .frame(height: 220)
    }
}
