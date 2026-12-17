import Foundation

public extension String {
	
	/// Returns `true` if the string is a valid email address.
	var isEmail: Bool {
		NSPredicate(
			format: "SELF MATCHES %@",
			"[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
		).evaluate(with: self)
	}
	
	/// Returns `true` if the string is not empty and contains only the `0-9` digits.
	var isNumeric: Bool {
		!isEmpty && range(
			of: "[^0-9]",
			options: .regularExpression
		) == nil
	}
	
	/// Returns `true` if the string is not empty and contains only alphanumeric characters.
	var isAlphanumeric: Bool {
		!isEmpty && rangeOfCharacter(
			from: CharacterSet.alphanumerics.inverted
		) == nil
	}
	
	/// Returns `true` if the string is not empty and contains only latin alphanumeric characters.
	var isLatinAlphanumeric: Bool {
		!isEmpty && range(
			of: "[^a-zA-Z0-9]",
			options: .regularExpression
		) == nil
	}
	
	/// Returns `true` if the string is not empty and contains only latin, cyrillic and `0-9` characters.
	var isCyrillicAlphanumeric: Bool {
		!isEmpty && range(
			of: "[^a-zA-Zа-яёА-ЯЁ0-9]",
			options: .regularExpression
		) == nil
	}
	
	/// Returns a Boolean value indicating whether the string begins
	/// with a whitespace or a newline character.
	var isBeginWithWhitespaceOrNewLine: Bool {
		guard let first = unicodeScalars.first else {
			return false
		}
		return CharacterSet
			.whitespacesAndNewlines
			.contains(first)
	}
	
	/// Returns a Boolean value indicating whether the string
	/// contains at least one emoji.
	var containsEmoji: Bool {
		unicodeScalars.first {
			$0.isEmoji
		} != nil
	}
	
	/// Returns a Boolean value indicating whether the string
	/// contains at least one newline character.
	var containsNewLine: Bool {
		rangeOfCharacter(from: .newlines) != nil
	}
	
	/// Returns `true` if all the characters of the string are the same, otherwise `false`.
	///
	/// ```swift
	/// "aaa".allCharactersSame // true
	/// "aba".allCharactersSame // false
	/// ```
	var allCharactersSame: Bool {
		enumerated().reduce(true) { partialResult, item in
			guard item.offset < (count - 1) else {
				return partialResult
			}
			return partialResult && item.element == self[item.offset + 1]
		}
	}
	
}
