import Foundation

public extension String {
	
	/// Returns a new string without the specified prefix.
	///
	/// ```swift
	/// "ZenSwift".deletingPrefix("Zen") // "Swift"
	/// ```
	///
	/// - Parameter prefix: The prefix to delete.
	/// - Returns: The string without `prefix`, or the receiver if it does not start with `prefix`.
	func deletingPrefix(_ prefix: String) -> String {
		guard hasPrefix(prefix) else {
			return self
		}
		return String(dropFirst(prefix.count))
	}
	
	/// Returns a new string without the specified suffix.
	///
	/// ```swift
	/// "ZenSwift".deletingSuffix("Swift") // "Zen"
	/// ```
	///
	/// - Parameter suffix: The suffix to delete.
	/// - Returns: The string without `suffix`, or the receiver if it does not end with `suffix`.
	func deletingSuffix(_ suffix: String) -> String {
		guard hasSuffix(suffix) else {
			return self
		}
		return String(dropLast(suffix.count))
	}
	
}
