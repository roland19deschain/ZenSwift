import Foundation

public extension String {
	
	/// Returns an array of strings made by separating the receiver by newlines.
	///
	/// ```swift
	/// "a\nb".lines // ["a", "b"]
	/// ```
	var lines: [String] {
		var result: [String] = []
		enumerateLines { line, stop in
			result.append(line)
		}
		return result
	}
	
}
