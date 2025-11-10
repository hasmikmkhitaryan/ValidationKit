//
//  NonEmptyStringValidator.swift
//  ValidationKit
//
//  Created by Hasmik Mirzakhanyan on 07.11.25.
//

import Foundation

/// A validator that checks whether a `String` is non-empty.
///
/// This validator optionally trims whitespace and newlines from the string before validating.
/// By default, trimming is enabled.
///
/// Example usage:
/// ```swift
/// let validator = NonEmptyStringValidator()
/// let result = validator.validate("  Hello  ")
/// // result is .success
/// ```
///
/// - Note: If the string is empty after optional trimming, validation fails with a message.
///
public struct NonEmptyStringValidator: Validator {
    public typealias Value = String
    /// Whether to trim whitespace and newlines before validating.
    public let trimsWhitespaceAndNewlines: Bool

    /// Initializes a new non-empty string validator.
    ///
    /// - Parameter trimsWhitespaceAndNewlines: If true, trims whitespace and newlines before validation. Defaults to true.
    public init(trimsWhitespaceAndNewlines: Bool = true) {
        self.trimsWhitespaceAndNewlines = trimsWhitespaceAndNewlines
    }

    /// Validates that the input string is not empty.
    ///
    /// - Parameter value: The string to validate.
    /// - Returns: `.success` if non-empty, otherwise `.failure` with an error message.
    public func validate(_ value: String) -> ValidationResult {
        let stringToCheck = trimsWhitespaceAndNewlines ? value.trimmingCharacters(in: .whitespacesAndNewlines) : value

        guard !stringToCheck.isEmpty else {
            return .failure("Value must not be empty.")
        }

        return .success
    }
}
