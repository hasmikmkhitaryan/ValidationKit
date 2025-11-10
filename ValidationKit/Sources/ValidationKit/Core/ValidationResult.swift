//
//  ValidationResult.swift
//  ValidationKit
//
//  Created by Hasmik Mirzakhanyan on 07.11.25.
//

/// Represents the result of a validation operation.
public enum ValidationResult {
    /// Indicates the validation was successful.
    case success
    /// Indicates the validation failed with an associated error message.
    case failure(String)
    
    /// Returns `true` if the validation was successful, `false` otherwise.
    public var isValid: Bool {
        switch self {
        case .success:
            return true
        case .failure:
            return false
        }
    }
    
//    /// Creates a failure result with the given error message.
//    /// - Parameter message: The error message associated with the failure.
//    /// - Returns: A `ValidationResult` representing failure with the provided message.
//    public static func failure(_ message: String) -> ValidationResult {
//        return .failure(message)
//    }
    
    /// Merges the current validation result with another.
    /// - Parameter other: Another `ValidationResult` to merge with.
    /// - Returns: The first failure if any of the two results is a failure; otherwise, `.success`.
    public func merged(with other: ValidationResult) -> ValidationResult {
        switch (self, other) {
        case (.failure(let message), _):
            return .failure(message)
        case (.success, .failure(let message)):
            return .failure(message)
        case (.success, .success):
            return .success
        }
    }
}
