import Foundation

public extension String {
	
	/// Returns the string converted to camel case.
	///
	/// ```swift
	/// "Hello big world".camelCased // "helloBigWorld"
	/// ```
	var camelCased: String {
		guard contains(" ") || contains("\n") else {
			return lowercased()
		}
		let processed: String = lowercased()
			.capitalized
			.replacingOccurrences(of: " ", with: "")
			.replacingOccurrences(of: "\n", with: "")
		return processed.prefix(1).lowercased() + processed.dropFirst()
	}
	
}
