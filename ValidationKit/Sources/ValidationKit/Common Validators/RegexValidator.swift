//
//  RegexValidator.swift
//  ValidationKit
//
//  Created by Hasmik Mirzakhanyan on 07.11.25.
//

import Foundation

/// A validator that checks if a string fully matches a given regular expression pattern.
public struct RegexValidator: Validator {
    public typealias Value = String
    /// The regular expression pattern to match against.
    public let pattern: String

    /// The options to use when compiling the regular expression.
    public let options: NSRegularExpression.Options

    /// The options to use when matching the regular expression.
    public let matchingOptions: NSRegularExpression.MatchingOptions

    /// Initializes a new `RegexValidator`.
    /// - Parameters:
    ///   - pattern: The regular expression pattern to match.
    ///   - options: The options to use when compiling the regex. Defaults to [].
    ///   - matchingOptions: The options to use when matching the regex. Defaults to [].
    public init(pattern: String,
                options: NSRegularExpression.Options = [],
                matchingOptions: NSRegularExpression.MatchingOptions = []) {
        self.pattern = pattern
        self.options = options
        self.matchingOptions = matchingOptions
    }

    /// Validates whether the entire input string matches the regex pattern.
    /// - Parameter value: The string to validate.
    /// - Returns: `.success` if the entire string matches the pattern, otherwise `.failure` with an error message.
    public func validate(_ value: String) -> ValidationResult {
        guard let regex = try? NSRegularExpression(pattern: pattern, options: options) else {
            return .failure("Invalid regular expression pattern.")
        }

        let range = NSRange(location: 0, length: value.utf16.count)
        if let match = regex.firstMatch(in: value, options: matchingOptions, range: range),
           match.range == range {
            return .success
        } else {
            return .failure("String does not match the regular expression pattern.")
        }
    }
}

/// Example usage:
/// ```swift
/// let validator = RegexValidator(pattern: "^[0-9]{3}-[0-9]{2}-[0-9]{4}$")
/// let result = validator.validate("123-45-6789")
/// switch result {
/// case .success:
///     print("Valid SSN")
/// case .failure(let message):
///     print("Invalid SSN: \(message)")
/// }
/// ```
