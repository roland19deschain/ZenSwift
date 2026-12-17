import Foundation

public extension Dictionary {
	
	/// Returns a new dictionary containing the values of this dictionary
	/// with the keys transformed by the given closure.
	///
	/// If the closure maps several keys to the same new key,
	/// only one of the corresponding values is kept.
	///
	/// ```swift
	/// [1: "a", 2: "b"].mapKeys { "\($0)" } // ["1": "a", "2": "b"]
	/// ```
	///
	/// - Parameter transformer: A closure that transforms a key of this dictionary.
	/// - Returns: A dictionary with the transformed keys and the original values.
	func mapKeys<T: Hashable>(
		_ transformer: (Key) -> T
	) -> [T: Value] {
		compactMapKeys(transformer)
	}
	
	/// Returns a new dictionary containing the values of this dictionary
	/// with the keys transformed by the given closure.
	///
	/// Key-value pairs for which the closure returns `nil` are omitted.
	/// If the closure maps several keys to the same new key,
	/// only one of the corresponding values is kept.
	///
	/// ```swift
	/// ["1": "a", "x": "b"].compactMapKeys { Int($0) } // [1: "a"]
	/// ```
	///
	/// - Parameter transformer: A closure that transforms a key of this dictionary
	///   into an optional new key.
	/// - Returns: A dictionary with the non-`nil` transformed keys and the original values.
	/// - Throws: Rethrows any error thrown by `transformer`.
	func compactMapKeys<T: Hashable>(
		_ transformer: ((Key) throws -> T?)
	) rethrows -> [T: Value] {
		try reduce(into: [T: Value](minimumCapacity: count)) { (result, pair) in
			if let key = try transformer(pair.key) {
				result[key] = pair.value
			}
		}
	}
	
}
