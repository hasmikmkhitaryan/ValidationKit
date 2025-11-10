//
//  AnyValidator.swift
//  ValidationKit
//
//  Created by Hasmik Mirzakhanyan on 07.11.25.
//



/// Type-erased validator.
public struct AnyValidator<Value>: Validator {
    private let _validate: (Value) -> ValidationResult
    public init<V: Validator>(_ validator: V) where V.Value == Value {
        self._validate = validator.validate
    }
    public init(_ validate: @escaping (Value) -> ValidationResult) {
        self._validate = validate
    }
    public func validate(_ value: Value) -> ValidationResult { _validate(value) }
}