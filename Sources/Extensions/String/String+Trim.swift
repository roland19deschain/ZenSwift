import Foundation

// MARK: - Trim / Common

public extension String {
	
	/// Returns a new string made by removing whitespaces and new lines
	/// from both ends of the string.
	var trimmed: String {
		trimmingCharacters(in: .whitespacesAndNewlines)
	}
	
	/// Removes whitespaces and new lines from both ends of the string.
	mutating func trim() {
		self = trimmingCharacters(in: .whitespacesAndNewlines)
	}
	
}

// MARK: - Trim / Tail

public extension String {
	
	/// Returns a new string made by removing whitespaces and new lines
	/// from the end of the string.
	var trimmedTail: String {
		replacingOccurrences(
			of: "\\s+$",
			with: "",
			options: .regularExpression
		)
	}
	
	/// Removes whitespaces and new lines from the end of the string.
	mutating func trimTail() {
		self = replacingOccurrences(
			of: "\\s+$",
			with: "",
			options: .regularExpression
		)
	}
	
}

// MARK: - Trim / Head

public extension String {
	
	/// Returns a new string made by removing whitespaces and new lines
	/// from the start of the string.
	var trimmedHead: String {
		replacingOccurrences(
			of: "^\\s+",
			with: "",
			options: .regularExpression
		)
	}
	
	/// Removes whitespaces and new lines from the start of the string.
	mutating func trimHead() {
		self = replacingOccurrences(
			of: "^\\s+",
			with: "",
			options: .regularExpression
		)
	}
	
}

// MARK: - Truncate

public extension String {
	
	/// The position in a string where the truncation occurs.
	enum TruncationPosition: Sendable {
		/// The beginning of the string is cut off.
		case head
		/// The middle of the string is cut off.
		case middle
		/// The end of the string is cut off.
		case tail
	}
	
	/// Returns the string truncated to the specified limit at the specified position,
	/// with the `replacement` string inserted instead of the cut piece.
	///
	/// If the string is not longer than `limit`, it is returned unchanged.
	/// The length of `replacement` is not counted in `limit`.
	///
	/// ```swift
	/// "Hello, world".truncated(limit: 5, replacement: "…")                    // "Hello…"
	/// "Hello, world".truncated(limit: 5, position: .head, replacement: "…")   // "…world"
	/// "Hello, world".truncated(limit: 6, position: .middle, replacement: "…") // "Hel…rld"
	/// ```
	///
	/// - Parameters:
	///   - limit: The maximum number of characters kept from the original string.
	///   - position: The position in the string to be truncated.
	///   - replacement: A string that is placed instead of the cut piece.
	/// - Returns: A string obtained by truncating the receiver.
	func truncated(
		limit: Int,
		position: TruncationPosition = .tail,
		replacement: String = ""
	) -> String {
		guard count > limit else {
			return self
		}
		switch position {
		case .head:
			return replacement + suffix(limit)
		case .middle:
			let halfLimit: Float = Float(limit) / 2
			let headCount: Int = Int(ceil(halfLimit))
			let tailCount: Int = Int(floor(halfLimit))
			return "\(prefix(headCount))\(replacement)\(suffix(tailCount))"
		case .tail:
			return prefix(limit) + replacement
		}
	}
	
	/// Truncates the string to the specified limit at the specified position,
	/// inserting the `replacement` string instead of the cut piece.
	///
	/// If the string is not longer than `limit`, it stays unchanged.
	/// The length of `replacement` is not counted in `limit`.
	///
	/// - Parameters:
	///   - limit: The maximum number of characters kept from the original string.
	///   - position: The position in the string to be truncated.
	///   - replacement: A string that is placed instead of the cut piece.
	mutating func truncate(
		limit: Int,
		position: TruncationPosition = .tail,
		replacement: String = ""
	) {
		guard count > limit else {
			return
		}
		switch position {
		case .head:
			self = replacement + suffix(limit)
		case .middle:
			let halfLimit: Float = Float(limit) / 2
			let headCount: Int = Int(ceil(halfLimit))
			let tailCount: Int = Int(floor(halfLimit))
			self = "\(prefix(headCount))\(replacement)\(suffix(tailCount))"
		case .tail:
			self = prefix(limit) + replacement
		}
	}
	
}
