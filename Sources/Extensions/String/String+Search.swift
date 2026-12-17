import Foundation

public extension String {
	
	/// Finds and returns the ranges of all non-overlapping occurrences of the given substring
	/// within the receiver, subject to the given options, using the specified locale, if any.
	///
	/// ```swift
	/// "abcabc".ranges(of: "bc").count // 2
	/// ```
	///
	/// - Parameters:
	///   - substring: The string to search for.
	///   - options: The options to use for the search.
	///   - locale: The locale to use for the search.
	/// - Returns: The ranges of all occurrences of `substring`, or an empty array if there are none.
	func ranges(
		of substring: String,
		options: CompareOptions = [],
		locale: Locale? = nil
	) -> [Range<Index>] {
		var ranges: [Range<Index>] = []
		while let range = range(
			of: substring,
			options: options,
			range: (ranges.last?.upperBound ?? startIndex)..<endIndex,
			locale: locale
		) {
			ranges.append(range)
		}
		return ranges
	}
	
	/// Returns the position of the first occurrence of the given string within the given search range,
	/// subject to the given options, using the specified locale, if any.
	///
	/// ```swift
	/// "hello".firstPosition(of: "ll") // 2
	/// ```
	///
	/// - Parameters:
	///   - string: The string to search for.
	///   - options: The options to use for the search.
	///   - searchRange: The range of the receiver to search in, or `nil` to search the whole string.
	///   - locale: The locale to use for the search.
	/// - Returns: The offset of the first occurrence of `string` from `startIndex`, or `nil` if it is not found.
	func firstPosition(
		of string: Self,
		options: String.CompareOptions = [],
		searchRange: Range<String.Index>? = nil,
		locale: Locale? = nil
	) -> Int? {
		guard let index = range(
			of: string,
			options: options,
			range: searchRange,
			locale: locale
		)?.lowerBound else {
			return nil
		}
		return distance(from: startIndex, to: index)
	}
	
}
