//
//  ValidationModifier.swift
//  ValidationKit
//
//  Created by Hasmik Mirzakhanyan on 10.11.25.
//

import SwiftUI
import ValidationKit

public struct ValidationModifier<V: Validator>: ViewModifier where V.Value == String {
    let validator: V
    @Binding var text: String
    @State private var message: String?

    public func body(content: Content) -> some View {
        VStack(alignment: .leading) {
            content
                .onChange(of: text) { oldValue, newValue in
                    let result = validator.validate(newValue)
                    switch result {
                        case .success:
                            message = nil
                        case .failure(let errorMessage):
                            message = errorMessage
                    }
                }

            if let message {
                Text(message)
                    .font(.caption)
                    .foregroundColor(.red)
            }
        }
    }
}


public extension View {
    func validated<V: Validator>(
        with validator: V,
        text: Binding<String>
    ) -> some View where V.Value == String {
        modifier(ValidationModifier(validator: validator, text: text))
    }
}

