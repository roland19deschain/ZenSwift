import Foundation

public extension Collection {
	
	/// Returns the element at the specified index if it is within bounds, otherwise `nil`.
	///
	/// ```swift
	/// [1, 2, 3][safe: 1] // 2
	/// [1, 2, 3][safe: 5] // nil
	/// ```
	///
	/// - Parameter index: The position of the element to access.
	/// - Returns: The element at `index`, or `nil` if `index` is out of bounds.
	subscript(safe index: Index) -> Element? {
		indices.contains(index) ? self[index] : nil
	}
	
}
