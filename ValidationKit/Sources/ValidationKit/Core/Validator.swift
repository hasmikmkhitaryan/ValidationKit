//
//  Validator.swift
//  ValidationKit
//
//  Created by Hasmik Mirzakhanyan on 07.11.25.
//


/// A type that can validate a value of type `Value`.
public protocol Validator<Value> {
    associatedtype Value
    func validate(_ value: Value) -> ValidationResult
}