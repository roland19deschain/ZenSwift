import Foundation

public extension StringProtocol {
	
	/// Returns the character at the specified offset.
	///
	/// ```swift
	/// "Swift"[1] // "w"
	/// ```
	///
	/// - Precondition: `offset` must be within the bounds of the string.
	/// - Parameter offset: The offset of the character from `startIndex`.
	/// - Returns: The character at `offset`.
	subscript(offset: Int) -> Character {
		self[index(startIndex, offsetBy: offset)]
	}
	
	/// Returns the character at the specified offset if it is within the string length, otherwise `nil`.
	///
	/// ```swift
	/// "Swift"[safe: 1]  // "w"
	/// "Swift"[safe: 10] // nil
	/// "Swift"[safe: -1] // nil
	/// ```
	///
	/// - Parameter index: The offset of the character from `startIndex`.
	/// - Returns: The character at `index`, or `nil` if `index` is out of bounds.
	subscript(safe index: Int) -> Character? {
		(0..<count).contains(index) ? self[index] : nil
	}
	
	/// Returns a subsequence at the specified range of offsets.
	///
	/// ```swift
	/// "Swift"[1..<3] // "wi"
	/// ```
	///
	/// - Precondition: `range` must be within the bounds of the string.
	/// - Parameter range: The range of offsets from `startIndex`.
	/// - Returns: The subsequence at `range`.
	subscript(range: Range<Int>) -> SubSequence {
		let start = index(startIndex, offsetBy: range.lowerBound)
		return self[start..<index(start, offsetBy: range.count)]
	}
	
	/// Returns a subsequence at the specified range of offsets.
	///
	/// ```swift
	/// "Swift"[1...3] // "wif"
	/// ```
	///
	/// - Precondition: `range` must be within the bounds of the string.
	/// - Parameter range: The range of offsets from `startIndex`.
	/// - Returns: The subsequence at `range`.
	subscript(range: ClosedRange<Int>) -> SubSequence {
		let start = index(startIndex, offsetBy: range.lowerBound)
		return self[start..<index(start, offsetBy: range.count)]
	}
	
	/// Returns a subsequence at the specified range of offsets.
	///
	/// ```swift
	/// "Swift"[2...] // "ift"
	/// ```
	///
	/// - Precondition: `range` must be within the bounds of the string.
	/// - Parameter range: The range of offsets from `startIndex`.
	/// - Returns: The subsequence at `range`.
	subscript(range: PartialRangeFrom<Int>) -> SubSequence {
		self[index(startIndex, offsetBy: range.lowerBound)...]
	}
	
	/// Returns a subsequence at the specified range of offsets.
	///
	/// ```swift
	/// "Swift"[...2] // "Swi"
	/// ```
	///
	/// - Precondition: `range` must be within the bounds of the string.
	/// - Parameter range: The range of offsets from `startIndex`.
	/// - Returns: The subsequence at `range`.
	subscript(range: PartialRangeThrough<Int>) -> SubSequence {
		self[...index(startIndex, offsetBy: range.upperBound)]
	}
	
	/// Returns a subsequence at the specified range of offsets.
	///
	/// ```swift
	/// "Swift"[..<2] // "Sw"
	/// ```
	///
	/// - Precondition: `range` must be within the bounds of the string.
	/// - Parameter range: The range of offsets from `startIndex`.
	/// - Returns: The subsequence at `range`.
	subscript(range: PartialRangeUpTo<Int>) -> SubSequence {
		self[..<index(startIndex, offsetBy: range.upperBound)]
	}
	
}
