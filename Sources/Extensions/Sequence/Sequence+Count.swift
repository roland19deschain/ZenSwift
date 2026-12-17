import Foundation

public extension Sequence {
	
	/// Returns the number of elements of the sequence that satisfy the given predicate.
	///
	/// ```swift
	/// [1, 2, 3, 4].count { $0.isMultiple(of: 2) } // 2
	/// ```
	///
	/// - Parameter shouldCount: A closure that takes an element and returns a Boolean value
	///   indicating whether to count the element.
	/// - Returns: The number of elements that satisfy `shouldCount`.
	func count(_ shouldCount: (Iterator.Element) -> Bool) -> Int {
		var count = 0
		for element in self {
			guard shouldCount(element) else {
				continue
				
			}
			count += 1
		}
		return count
	}
	
}
