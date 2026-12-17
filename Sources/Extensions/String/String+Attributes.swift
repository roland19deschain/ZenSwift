import Foundation

public extension String {
	
	/// Returns an attributed string made from the receiver with the given attributes.
	///
	/// - Parameter attributes: The attributes to apply to the whole string.
	/// - Returns: An attributed string with the receiver's text and the given attributes.
	func attributed(
		_ attributes: [NSAttributedString.Key: Any]? = nil
	) -> NSAttributedString {
		NSAttributedString(
			string: self,
			attributes: attributes
		)
	}
	
}
