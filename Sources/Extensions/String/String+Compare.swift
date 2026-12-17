import Foundation

public extension String {
	
	/// Returns a Boolean value indicating whether the string is ordered before the given string.
	///
	/// By default, the comparison is case insensitive and ignores diacritic marks.
	///
	/// ```swift
	/// "apple".isAscended(to: "Banana") // true
	/// ```
	///
	/// - Parameters:
	///   - text: The string to compare with.
	///   - options: The options to use for the comparison.
	/// - Returns: `true` if the receiver is ordered before `text`, otherwise `false`.
	func isAscended(
		to text: String,
		options: CompareOptions = [.caseInsensitive, .diacriticInsensitive]
	) -> Bool {
		compare(
			text,
			options: options
		) == .orderedAscending
	}
	
	/// Returns a Boolean value indicating whether the string is ordered after the given string.
	///
	/// By default, the comparison is case insensitive and ignores diacritic marks.
	///
	/// ```swift
	/// "Banana".isDescended(to: "apple") // true
	/// ```
	///
	/// - Parameters:
	///   - text: The string to compare with.
	///   - options: The options to use for the comparison.
	/// - Returns: `true` if the receiver is ordered after `text`, otherwise `false`.
	func isDescended(
		to text: String,
		options: CompareOptions = [.caseInsensitive, .diacriticInsensitive]
	) -> Bool {
		compare(
			text,
			options: options
		) == .orderedDescending
	}
	
	/// Returns a Boolean value indicating whether the string is equal to the given string.
	///
	/// By default, the comparison is case insensitive and ignores diacritic marks.
	///
	/// ```swift
	/// "Café".isSame(as: "cafe") // true
	/// ```
	///
	/// - Parameters:
	///   - text: The string to compare with.
	///   - options: The options to use for the comparison.
	/// - Returns: `true` if the receiver is equal to `text`, otherwise `false`.
	func isSame(
		as text: String,
		options: CompareOptions = [.caseInsensitive, .diacriticInsensitive]
	) -> Bool {
		compare(
			text,
			options: options
		) == .orderedSame
	}
	
	/// Compares the receiver with the given version string.
	///
	/// Before the comparison, the version with fewer components is padded with zeros,
	/// so `"1.0"` and `"1.0.0"` are considered the same.
	///
	/// ```swift
	/// "1.0.0".versionCompare("1.0.0") // .orderedSame
	/// "0.0.2".versionCompare("0.0.1") // .orderedDescending
	/// "1.0.0".versionCompare("1.1")   // .orderedAscending
	/// ```
	///
	/// - Parameters:
	///   - otherVersion: The version string to compare with.
	///   - delimiter: The delimiter of version components.
	/// - Returns: The result of comparing the two version strings.
	func versionCompare(
		_ otherVersion: String,
		delimiter: String = "."
	) -> ComparisonResult {
		var versionComponents: [String] = components(separatedBy: delimiter)
		var otherVersionComponents: [String] = otherVersion.components(
			separatedBy: delimiter
		)
		let lengthDiff: Int = versionComponents.count - otherVersionComponents.count
		
		if lengthDiff == 0 {
			return compare(otherVersion, options: .numeric)
		} else {
			let zeros: [String] = Array(
				repeating: "0",
				count: abs(lengthDiff)
			)
			if lengthDiff > 0 {
				otherVersionComponents.append(contentsOf: zeros)
			} else {
				versionComponents.append(contentsOf: zeros)
			}
			let lhsVersion: String = versionComponents.joined(separator: delimiter)
			let rhsVersion: String = otherVersionComponents.joined(separator: delimiter)
			return lhsVersion.compare(rhsVersion, options: .numeric)
		}
	}
	
}
