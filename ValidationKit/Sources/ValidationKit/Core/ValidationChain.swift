//
//  ValidationChain.swift
//  ValidationKit
//
//  Created by Hasmik Mirzakhanyan on 07.11.25.
//



/// A helper that chains multiple validators together.
public struct ValidationChain<Value>: Validator {
    private let validators: [AnyValidator<Value>]

    public init(_ validators: [AnyValidator<Value>]) {
        self.validators = validators
    }

    public func validate(_ value: Value) -> ValidationResult {
        for validator in validators {
            let result = validator.validate(value)
            if case .failure = result { return result }
        }
        return .success
    }

    public func appending<V: Validator>(_ validator: V) -> ValidationChain<Value> where V.Value == Value {
        ValidationChain<Value>(validators + [AnyValidator(validator)])
    }
}