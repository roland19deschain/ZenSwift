import Foundation

public extension String {
	
	/// Returns the first words of the string, joined back into a single string.
	///
	/// Words are separated by a single space character.
	///
	/// ```swift
	/// "The quick brown fox".prefixWords(2) // "The quick"
	/// ```
	///
	/// - Parameter count: The maximum number of words to return.
	/// - Returns: A string with the first `count` words of the receiver.
	func prefixWords(_ count: Int) -> String {
		components(separatedBy: " ")
			.prefix(count)
			.joined(separator: " ")
	}
	
}
