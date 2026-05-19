//
//  AppModel.swift
//  Calculator
//
//  Create by Alish Kumar on 19/05/26.
//

import SwiftUI

class MainViewModel: ObservableObject {

    // MARK: - Variables

    @Published var result = ""
    @Published var resultReady = false

    let mathOperations = "+-*/%"
    var currentOperation: Operation = .unknown
    private var expression = ""

    let maxCalculatorLimit = 10


    // MARK: - Functions

    // calculates the value of the inputs
    func calculate() {
        guard !resultReady else { return }
        
        // don't evaluate empty expressions
        guard !expression.isEmpty else { return }

        // if the input contains an incomplete expression, then don't evaluate it.
        guard (!"+-*/".contains(expression.suffix(1))) else { return }
        
        guard containsBinaryOperation(expression) else { return }

        let evaluableExpression: String
        if expression.hasSuffix("%") {
            guard let percentageExpression = percentageResolvedExpression(from: expression) else { return }
            evaluableExpression = percentageExpression
        } else {
            evaluableExpression = expression
        }

        let exp: NSExpression = NSExpression(format: evaluableExpression)
        guard let computedValue: Double = exp.expressionValue(with:nil, context: nil) as? Double else { return }

        // assign the computed value as a string
        let computedResult = computedValue.clean(places: 3)
        self.result = "\(displayExpression(expression))= \(computedResult)"
        self.expression = computedResult

        // reset the current operation
        self.currentOperation = .unknown

        // publish to views that the result has been computed
        self.resultReady = true
    }

    func set(operation: Operation) {
        switch operation {
            // convert string to Double
            // add +- sign to the input
        case .plusMinus:
            guard let input = Double(expression) else { return }

            self.expression = (-input).clean(places: 3)
            self.result = displayExpression(expression)
            self.currentOperation = .unknown

        default:
            break
        }
    }


    func addOperation(operation: Operation) {
        // don't allow operators on empty input (except minus for negative numbers)
        guard !expression.isEmpty || operation == .minus else { return }

        if resultReady {
            self.resultReady = false
        }

        // check if the last input is an operation
        // If it is, then replace the operation
        if currentOperation != .unknown {
            if mathOperations.contains(expression.suffix(1)) {
                // replace the last operation with the new operation
                self.expression.removeLast()

                // update the current operation and return
                expression += operation.rawValue
                result = displayExpression(expression)
                self.currentOperation = operation
                return
            }
        }

        // add the current operation to the input if current operation is unknown
        // we do not want to have multiple operations
        expression += operation.rawValue
        result = displayExpression(expression)
        self.currentOperation = operation
    }

    func updateExpression(from editedText: String) {
        let updatedExpression = calculatorExpression(from: editedText)
        
        self.expression = updatedExpression
        self.result = editedText
        self.resultReady = false
        self.currentOperation = operationEndingExpression(updatedExpression)
    }


    // MARK: - Functions

    // Function is called from the Calculator Pad View.
    // Performs the action for various Calculator Buttons
    func performAction(for pad: DialPad) {
        switch pad {
        case .zero, .one, .two, .three, .four, .five, .six, .seven, .eight, .nine:

            if resultReady {
                self.expression = ""
                self.resultReady = false
            }

            // Set maximum calculator number input limit
            guard currentNumber.count <= maxCalculatorLimit else { return }

            self.expression += pad.rawValue
            self.result = displayExpression(expression)
            self.resultReady = false

        case .clear:
            reset()

        case .delete:
            deleteLastInput()

        case .plusMinus:
            self.set(operation: .plusMinus)

        case .percentage:
            self.addOperation(operation: .modulo)

        case .divide:
            self.addOperation(operation: .divide)

        case .multiply:
            self.addOperation(operation: .multiply)

        case .substract:
            self.addOperation(operation: .minus)

        case .plus:
            self.addOperation(operation: .plus)

        case .decimal:
            // after a result with no pending operation, start a fresh number
            if resultReady {
                self.expression = "0"
                self.resultReady = false
            }

            // check the current number segment (after last operator) for an existing decimal
            guard !currentNumber.contains(".") else { return }
            self.expression += pad.rawValue
            self.result = displayExpression(expression)

        case .revert:
            self.reset()

        case .equal:
            self.calculate()
        }
    }

    // reset the variables & start anew.
    func reset() {
        self.result = ""
        self.expression = ""
        self.currentOperation = .unknown
        self.resultReady = false
    }

    private func deleteLastInput() {
        if resultReady {
            guard let expressionText = result.components(separatedBy: "=").first else { return }
            self.expression = calculatorExpression(from: expressionText)
            self.resultReady = false
        }
        
        guard !expression.isEmpty else {
            reset()
            return
        }
        
        self.expression.removeLast()
        self.result = displayExpression(expression)
        self.currentOperation = operationEndingExpression(expression)
        
        if expression.isEmpty {
            reset()
        }
    }

    private var currentNumber: String {
        guard !expression.isEmpty else { return "" }
        guard let lastCharacter = expression.last, !mathOperations.contains(lastCharacter) else { return "" }
        
        return expression.split(whereSeparator: { mathOperations.contains($0) }).last.map(String.init) ?? expression
    }

    private func displayExpression(_ expression: String) -> String {
        expression
            .replacingOccurrences(of: "*", with: "x")
            .replacingOccurrences(of: "/", with: "÷")
    }

    private func calculatorExpression(from displayText: String) -> String {
        let expressionText = displayText.components(separatedBy: "=").first ?? displayText
        let normalizedText = expressionText
            .replacingOccurrences(of: "x", with: "*")
            .replacingOccurrences(of: "X", with: "*")
            .replacingOccurrences(of: "×", with: "*")
            .replacingOccurrences(of: "÷", with: "/")
            .filter { character in
                character.isNumber || ".+-*/%".contains(character)
            }
        
        return String(normalizedText)
    }

    private func operationEndingExpression(_ expression: String) -> Operation {
        switch expression.last {
        case "+":
            return .plus
        case "-":
            return .minus
        case "*":
            return .multiply
        case "/":
            return .divide
        case "%":
            return .modulo
        default:
            return .unknown
        }
    }
    
    private func containsBinaryOperation(_ expression: String) -> Bool {
        for (index, character) in expression.enumerated() {
            if "+-*/".contains(character), !(character == "-" && index == 0) {
                return true
            }
        }
        
        return false
    }
    
    private func percentageResolvedExpression(from expression: String) -> String? {
        let expressionWithoutPercent = String(expression.dropLast())
        let characters = Array(expressionWithoutPercent)
        
        guard let operationIndex = characters.indices.reversed().first(where: { index in
            "+-*/".contains(characters[index]) && index != 0
        }) else { return nil }
        
        let leftExpression = String(characters[..<operationIndex])
        let percentageText = String(characters[(operationIndex + 1)...])
        
        guard !leftExpression.isEmpty,
              let percentageValue = Double(percentageText),
              let leftValue = evaluatedValue(for: leftExpression) else { return nil }
        
        let operation = characters[operationIndex]
        let resolvedPercentage: Double
        
        switch operation {
        case "+", "-":
            resolvedPercentage = leftValue * percentageValue / 100
        case "*", "/":
            resolvedPercentage = percentageValue / 100
        default:
            return nil
        }
        
        return "\(leftExpression)\(operation)\(resolvedPercentage.clean(places: 8))"
    }
    
    private func evaluatedValue(for expression: String) -> Double? {
        let exp: NSExpression = NSExpression(format: expression)
        return exp.expressionValue(with:nil, context: nil) as? Double
    }
}
