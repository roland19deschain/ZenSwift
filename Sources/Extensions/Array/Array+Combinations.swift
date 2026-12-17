import Foundation

public extension Array {
	
	/// Returns an array with all possible combinations without repetitions.
	///
	/// The order of elements inside a combination does not matter,
	/// so each set of elements appears only once.
	///
	/// ```swift
	/// [1, 2, 3].uniqueCombinations(taking: 2) // [[1, 2], [1, 3], [2, 3]]
	/// ```
	///
	/// - Parameter taking: The size of each combination. Must be less than or equal to `count`.
	/// - Returns: An array with all possible combinations without repetitions,
	///   or an empty array if `taking` is greater than `count`.
	func uniqueCombinations(taking: Int) -> [[Element]] {
		guard count >= taking else {
			return []
		}
		guard count > 0 && taking > 0 else {
			return [[]]
		}
		guard taking != 1 else {
			return map {
				[$0]
			}
		}
		var combinations: [[Element]] = []
		
		for (index, element) in enumerated() {
			var reducedElements: [Element] = self
			
			reducedElements.removeFirst(index + 1)
			
			combinations += reducedElements
				.uniqueCombinations(taking: taking - 1)
				.map {
					[element] + $0
				}
		}
		
		return combinations
	}
	
	/// Returns an array with all possible combinations with repetitions.
	///
	/// The order of elements inside a combination does not matter,
	/// but the same element may be taken more than once.
	///
	/// ```swift
	/// [1, 2].combinations(taking: 2) // [[1, 1], [1, 2], [2, 2]]
	/// ```
	///
	/// - Parameter taking: The size of each combination.
	/// - Returns: An array with all possible combinations with repetitions.
	func combinations(taking: Int) -> [[Element]] {
		guard count >= 0 && taking > 0 else {
			return [[]]
		}
		guard taking != 1 else {
			return map {
				[$0]
			}
		}
		var combinations: [[Element]] = []
		var reducedElements: [Element] = self
		
		for element in self {
			combinations += reducedElements
				.combinations(taking: taking - 1)
				.map { [element] + $0 }
			reducedElements.removeFirst()
		}
		
		return combinations
	}
	
}
