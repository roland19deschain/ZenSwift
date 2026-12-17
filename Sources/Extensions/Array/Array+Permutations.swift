import Foundation

public extension Array {
	
	/// Returns an array with all possible permutations without repetitions.
	///
	/// The order of elements inside a permutation matters,
	/// and each element is taken at most once.
	///
	/// ```swift
	/// [1, 2, 3].uniquePermutations(taking: 2) // [[1, 2], [1, 3], [2, 1], [2, 3], [3, 1], [3, 2]]
	/// ```
	///
	/// - Parameter taking: The size of each permutation. Must be less than or equal to `count`.
	/// - Returns: An array with all possible permutations without repetitions,
	///   or an empty array if `taking` is greater than `count`.
	func uniquePermutations(taking: Int) -> [[Element]] {
		guard count >= taking else {
			return []
		}
		guard count >= taking && taking > 0 else {
			return [[]]
		}
		guard taking != 1 else {
			return map {
				[$0]
			}
		}
		var result: [[Element]] = []
		
		for (index, element) in enumerated() {
			var reducedElements = self
			
			reducedElements.remove(at: index)
			
			result += reducedElements.uniquePermutations(
				taking: taking - 1
			).map {
				[element] + $0
			}
		}
		
		return result
	}
	
	/// Returns an array with all possible permutations with repetitions.
	///
	/// The order of elements inside a permutation matters,
	/// and the same element may be taken more than once.
	///
	/// ```swift
	/// [1, 2].permutations(taking: 2) // [[1, 1], [1, 2], [2, 1], [2, 2]]
	/// ```
	///
	/// - Parameter taking: The size of each permutation.
	/// - Returns: An array with all possible permutations with repetitions.
	func permutations(taking: Int) -> [[Element]] {
		guard count >= 0 && taking > 0 else {
			return [[]]
		}
		if taking == 1 {
			return map {[$0]}
		}
		var result: [[Element]] = []
		
		for element in self {
			result += permutations(
				taking: taking - 1
			).map {
				[element] + $0
				
			}
		}
		
		return result
	}
	
}
