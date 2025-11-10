//
//  PasswordValidator.swift
//  ValidationKit
//
//  Created by Hasmik Mirzakhanyan on 07.11.25.
//

import Foundation

/// A validator for password strings that checks for length, character types, and allowed symbols.
/// 
/// Use this validator to enforce password policies such as minimum and maximum length,
/// requirement of uppercase letters, lowercase letters, digits, and symbols.
/// 
/// Example usage:
/// ```swift
/// let validator = PasswordValidator(minLength: 10, maxLength: 20, requiresUppercase: true)
/// let result = validator.validate("MyPass123!")
/// switch result {
/// case .success:
///     print("Password is valid")
/// case .failure(let message):
///     print("Password validation failed: \(message)")
/// }
/// ```
public struct PasswordValidator: Validator {
    public typealias Value = String
    /// The minimum length required for the password. Default is 8.
    public let minLength: Int
    /// The maximum length allowed for the password. Optional, no max length if nil.
    public let maxLength: Int?
    /// Whether the password must contain at least one uppercase letter. Default is true.
    public let requiresUppercase: Bool
    /// Whether the password must contain at least one lowercase letter. Default is true.
    public let requiresLowercase: Bool
    /// Whether the password must contain at least one digit. Default is true.
    public let requiresDigit: Bool
    /// Whether the password must contain at least one symbol. Default is false.
    public let requiresSymbol: Bool
    /// The set of allowed symbols for the password. Defaults to common symbols.
    public let allowedSymbols: Set<Character>
    
    /// Initializes a new PasswordValidator with the given configuration.
    /// - Parameters:
    ///   - minLength: Minimum password length, default is 8.
    ///   - maxLength: Maximum password length, default is nil (no max).
    ///   - requiresUppercase: Require at least one uppercase letter, default true.
    ///   - requiresLowercase: Require at least one lowercase letter, default true.
    ///   - requiresDigit: Require at least one digit, default true.
    ///   - requiresSymbol: Require at least one symbol, default false.
    ///   - allowedSymbols: Set of allowed symbol characters, default is common symbols.
    public init(
        minLength: Int = 8,
        maxLength: Int? = nil,
        requiresUppercase: Bool = true,
        requiresLowercase: Bool = true,
        requiresDigit: Bool = true,
        requiresSymbol: Bool = false,
        allowedSymbols: Set<Character>? = nil
    ) {
        self.minLength = minLength
        self.maxLength = maxLength
        self.requiresUppercase = requiresUppercase
        self.requiresLowercase = requiresLowercase
        self.requiresDigit = requiresDigit
        self.requiresSymbol = requiresSymbol
        self.allowedSymbols = allowedSymbols ?? Set("!@#$%^&*()-_=+[]{}|;:',.<>?/`~\"\\")
    }
    
    /// Validate the given password string according to the configured rules.
    /// - Parameter value: The password string to validate.
    /// - Returns: `.success` if all rules pass, or `.failure(String)` with the first failed rule message.
    public func validate(_ value: String) -> ValidationResult {
        if value.count < minLength {
            return .failure("Password must be at least \(minLength) characters long.")
        }
        
        if let maxLength = maxLength, value.count > maxLength {
            return .failure("Password must be at most \(maxLength) characters long.")
        }
        
        if requiresUppercase && !value.contains(where: { $0.isUppercase }) {
            return .failure("Password must contain at least one uppercase letter.")
        }
        
        if requiresLowercase && !value.contains(where: { $0.isLowercase }) {
            return .failure("Password must contain at least one lowercase letter.")
        }
        
        if requiresDigit && !value.contains(where: { $0.isNumber }) {
            return .failure("Password must contain at least one digit.")
        }
        
        if requiresSymbol {
            let symbolsInPassword = value.filter { !($0.isLetter || $0.isNumber) }
            if symbolsInPassword.isEmpty {
                return .failure("Password must contain at least one symbol.")
            }
            let invalidSymbols = symbolsInPassword.filter { !allowedSymbols.contains($0) }
            if !invalidSymbols.isEmpty {
                let invalidList = invalidSymbols.map { String($0) }.joined(separator: ", ")
                return .failure("Password contains invalid symbols: \(invalidList). Allowed symbols are: \(String(allowedSymbols)).")
            }
        }
        
        return .success
    }
}
