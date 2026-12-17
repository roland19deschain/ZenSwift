import Foundation

public extension String {
	
	/// Returns `true` if there is at least one digit in the string.
	var hasDigits: Bool {
		rangeOfCharacter(
			from: .decimalDigits,
			options: .literal,
			range: nil
		) != nil
	}
	
	/// Returns a string consisting only of the digits of the receiver.
	///
	/// ```swift
	/// "+1 (555) 010-99".digits // "155501099"
	/// ```
	var digits: String {
		components(
			separatedBy: CharacterSet.decimalDigits.inverted
		).joined()
	}
	
}
