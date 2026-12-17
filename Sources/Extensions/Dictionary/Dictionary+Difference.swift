import Foundation

public extension Dictionary where Key: Comparable, Value: Equatable {
	
	/// Returns a new dictionary containing all the key-value pairs
	/// available in the receiver and not available in the argument.
	///
	/// ```swift
	/// ["a": 1].excluding(["a": 2])           // ["a": 1]
	/// ["a": 1].excluding(["a": 1])           // [:]
	/// ["a": 1].excluding(["a": 1, "b": 2])   // [:]
	/// ["a": 1, "b": 2].excluding(["a": 1])   // ["b": 2]
	/// ```
	///
	/// - Parameter dictionary: The dictionary whose key-value pairs will be excluded from the result.
	/// - Returns: A dictionary with the key-value pairs of the receiver that are not present in `dictionary`.
	func excluding(_ dictionary: Self) -> Self {
		filter {
			dictionary[$0.key] != self[$0.key]
		}.reduce([:]) { nextPartialResult, pair in
			var result = nextPartialResult
			result[pair.key] = pair.value
			return result
		}
	}
	
}
