import Foundation

public extension Dictionary {
	
	/// A strategy that resolves conflicting keys when merging dictionaries.
	enum MergeStrategy: Sendable {
		/// The value from the merged dictionary replaces the current value.
		case override
		/// The current value is kept, the value from the merged dictionary is ignored.
		case skip
	}
	
	/// Merges the dictionary with the given dictionaries.
	///
	/// The latter dictionaries override values of the keys that are already set.
	///
	/// - Warning: Keys and values of `dictionaries` are force cast to `Key` and `Value`,
	///   so passing incompatible types causes a runtime crash.
	/// - Parameter dictionaries: A comma-separated list of dictionaries.
	mutating func mergeByOverring<K, V>(_ dictionaries: Dictionary<K, V>...) {
		for dictionary in dictionaries {
			for (key, value) in dictionary {
				updateValue(value as! Value, forKey: key as! Key)
			}
		}
	}
	
	/// Merges the given dictionary into this dictionary using the given strategy.
	///
	/// ```swift
	/// var dictionary = ["a": 1]
	/// dictionary.merge(strategy: .skip, dictionary: ["a": 2, "b": 3]) // ["a": 1, "b": 3]
	/// ```
	///
	/// - Parameters:
	///   - strategy: A strategy that resolves conflicting keys.
	///   - dictionary: A dictionary to merge.
	mutating func merge(
		strategy: MergeStrategy,
		dictionary: [Key: Value]
	) {
		switch strategy {
		case .override:
			merge(dictionary) { (current, new) in new }
		case .skip:
			merge(dictionary) { (current, new) in current }
		}
	}
	
}
