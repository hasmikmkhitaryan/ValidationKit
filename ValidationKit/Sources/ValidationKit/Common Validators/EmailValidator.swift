//
//  EmailValidator.swift
//  ValidationKit
//
//  Created by Hasmik Mirzakhanyan on 07.11.25.
//

import Foundation

/// A validator that checks whether a string is a valid email address.
///
/// `EmailValidator` verifies that the input string is a non-empty valid email address
/// matching a specified regular expression pattern. It optionally enforces a maximum length.
///
/// The default regular expression pattern is based on a reasonable interpretation of RFC 5322.
///
/// Usage example:
/// ```swift
/// let validator = EmailValidator()
/// let result = validator.validate("user@example.com")
///
/// switch result {
/// case .success:
///     print("Valid email!")
/// case .failure(let message):
///     print("Invalid email: \(message)")
/// }
/// ```
///
/// You can also customize the pattern and maximum length:
/// ```swift
/// let customValidator = EmailValidator(pattern: "^[A-Z0-9._%+-]+@[A-Z0-9.-]+\\.[A-Z]{2,}$",
///                                      maxLength: 50)
/// ```
public struct EmailValidator: Validator {
    public typealias Value = String
    private let pattern: String
    private let maxLength: Int?
    private let regex: NSRegularExpression

    /// Initializes a new `EmailValidator`.
    /// - Parameters:
    ///   - pattern: A regular expression pattern string to validate the email address. Defaults to a reasonable RFC 5322-inspired pattern.
    ///   - maxLength: Optional maximum allowed length for the email string. If `nil`, no length check is performed.
    public init(
        pattern: String = #"^(?:(?:[a-zA-Z0-9!#$%&'*+/=?^_`{|}~-]+(?:\.[a-zA-Z0-9!#$%&'*+/=?^_`{|}~-]+)*)|"(?:[\x01-\x08\x0b\x0c\x0e-\x1f\x21\x23-\x5b\x5d-\x7f]|\\[\x01-\x09\x0b\x0c\x0e-\x7f])*")@(?:(?:[a-zA-Z0-9](?:[a-zA-Z0-9-]*[a-zA-Z0-9])?\.)+[a-zA-Z]{2,}|(?:\[(?:(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)(?:\.(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)){3})\]))$"#,
        maxLength: Int? = nil
    ) {
        self.pattern = pattern
        self.maxLength = maxLength
        self.regex = try! NSRegularExpression(pattern: pattern, options: [.caseInsensitive])
    }

    /// Validates the given email string.
    ///
    /// Checks that the string is non-empty, does not exceed `maxLength` if specified,
    /// and matches the provided regular expression pattern.
    /// - Parameter value: The string to validate as an email address.
    /// - Returns: A `ValidationResult` indicating success or failure with a message.
    public func validate(_ value: String) -> ValidationResult {
        if value.isEmpty {
            return .failure("Email address must not be empty.")
        }

        if let maxLength = maxLength, value.count > maxLength {
            return .failure("Email address must not exceed \(maxLength) characters.")
        }

        let range = NSRange(location: 0, length: value.utf16.count)
        if regex.firstMatch(in: value, options: [], range: range) == nil {
            return .failure("Email address format is invalid.")
        }

        return .success
    }
}
