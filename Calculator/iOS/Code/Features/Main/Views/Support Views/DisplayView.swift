//
//  DisplayView.swift
//  Calculator
//
//  Create by Alish Kumar on 19/05/26.
//

import SwiftUI
import UIKit

struct DisplayView: View {
    
    // MARK: - variables
    @EnvironmentObject var mainViewModel: MainViewModel
    
    let height: CGFloat
    let colorScheme: ColorScheme
    let duration: TimeInterval
    private let displayFontSize: CGFloat = 52
    private let visibleDisplayLines: CGFloat = 2
    
    
    // MARK: - views
    var body: some View {
        ZStack {
            ZStack {
                
                DisplayShape()
                    .foregroundColor(.displaySurface)
                
                VStack(spacing: 0) {
                    Spacer()
                    Rectangle()
                        .foregroundColor(.displayStripe)
                        .frame(height: 18)
                        .opacity(0.35)
                    Rectangle()
                        .foregroundColor(.brassAccent)
                        .frame(height: 18)
                        .opacity(0.4)
                }
                
                DisplayShape()
                    .stroke(style: StrokeStyle(lineWidth: 5, lineCap: .round, lineJoin: .round))
                    .foregroundColor(.label)
                    .padding(.horizontal, 2.25)
            }
            .frame(height: height * 0.25)
            
            .overlay(alignment: .trailing) {
                ZStack(alignment: .trailing) {
                    EditableDisplayTextView(
                        text: Binding(
                            get: { mainViewModel.result },
                            set: { mainViewModel.updateExpression(from: $0) }
                        ),
                        fontSize: displayFontSize,
                        visibleLineCount: visibleDisplayLines
                    )
                    .frame(height: displayFontSize * visibleDisplayLines * 1.15)
                    
                    if mainViewModel.result.isEmpty {
                        Text("0")
                            .foregroundColor(.label)
                            .font(TypefaceOne.regular.font(size: displayFontSize))
                            .tracking(4)
                            .opacity(0.6)
                            .allowsHitTesting(false)
                    }
                }
                .padding(.horizontal, 24)
            }
        }
    }
}

private struct EditableDisplayTextView: UIViewRepresentable {
    @Binding var text: String
    
    let fontSize: CGFloat
    let visibleLineCount: CGFloat
    
    func makeUIView(context: Context) -> UITextView {
        let textView = UITextView()
        
        textView.delegate = context.coordinator
        textView.backgroundColor = .clear
        textView.textColor = UIColor.label
        textView.font = UIFont(name: "Poppins-SemiBold", size: fontSize) ?? .systemFont(ofSize: fontSize, weight: .semibold)
        textView.textAlignment = .right
        textView.isScrollEnabled = true
        textView.showsVerticalScrollIndicator = false
        textView.alwaysBounceVertical = true
        textView.keyboardType = .numbersAndPunctuation
        textView.autocorrectionType = .no
        textView.autocapitalizationType = .none
        textView.textContainer.lineBreakMode = .byWordWrapping
        textView.textContainerInset = .zero
        textView.textContainer.lineFragmentPadding = 0
        textView.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        
        return textView
    }
    
    func updateUIView(_ uiView: UITextView, context: Context) {
        let lineHeight = uiView.font?.lineHeight ?? fontSize
        let displayHeight = lineHeight * visibleLineCount
        
        if uiView.text != text {
            uiView.text = text
            uiView.selectedRange = NSRange(location: uiView.text.count, length: 0)
            scrollToBottom(uiView)
        }
        
        if uiView.frame.height != displayHeight {
            scrollToBottom(uiView)
        }
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    private func scrollToBottom(_ textView: UITextView) {
        DispatchQueue.main.async {
            let bottomRange = NSRange(location: textView.text.count, length: 0)
            textView.scrollRangeToVisible(bottomRange)
        }
    }
    
    final class Coordinator: NSObject, UITextViewDelegate {
        private let parent: EditableDisplayTextView
        
        init(_ parent: EditableDisplayTextView) {
            self.parent = parent
        }
        
        func textViewDidChange(_ textView: UITextView) {
            parent.text = textView.text
            textView.scrollRangeToVisible(textView.selectedRange)
        }
        
        func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
            !text.contains { $0.isWhitespace }
        }
    }
}

struct DisplayView_Previews: PreviewProvider {
    static var previews: some View {
        DisplayView(height: 800, colorScheme: .dark, duration: 0.3)
            .environmentObject(MainViewModel())
            .padding(2)
    }
}
