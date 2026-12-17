import Foundation

public extension Sequence where Element: Hashable {
	
	/// Returns a new dictionary containing the key-value pairs,
	/// in which the key is a sequence element,
	/// and the value is the number of repetitions of this element in the sequence.
	///
	/// ```swift
	/// ["a", "b", "a"].repetitionsMap // ["a": 2, "b": 1]
	/// ```
	var repetitionsMap: [Element: Int] {
		Dictionary(
			map { ($0, 1) },
			uniquingKeysWith: +
		)
	}
	
	/// Returns the elements of the sequence with the maximum number of repetitions.
	///
	/// The order of the returned elements is not specified.
	///
	/// ```swift
	/// [1, 2, 2, 3, 3].mostRepeating // [2, 3] or [3, 2]
	/// ```
	var mostRepeating: [Element] {
		let repetitionsMap = self.repetitionsMap
		guard let maxValue = repetitionsMap.values.max() else {
			return []
		}
		return repetitionsMap
			.filter { $0.value == maxValue }
			.keys
			.map { $0 }
	}
	
}
