import Foundation

public extension String {
	
	/// Returns a localized version of the string, using the receiver as a key
	/// in the main bundle's `Localizable.strings` table.
	///
	/// - Parameter comment: The comment to place above the key-value pair in the strings file.
	/// - Returns: The localized string, or the receiver if no localization is found.
	func localized(comment: String = "") -> String {
		NSLocalizedString(self, comment: comment)
	}
	
}
