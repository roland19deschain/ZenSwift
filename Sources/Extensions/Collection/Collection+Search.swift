import Foundation

public extension Collection where Element: Equatable {
	
	/// Returns the first position where the specified value appears in the collection.
	///
	/// Unlike `firstIndex(of:)`, the result is an integer offset
	/// from `startIndex` rather than an `Index`.
	///
	/// ```swift
	/// [10, 20, 30, 20].firstPosition(of: 20) // 1
	/// ```
	///
	/// - Parameter element: The element to search for.
	/// - Returns: The offset of the first occurrence of `element`, or `nil` if it is not found.
	func firstPosition(of element: Element) -> Int? {
		guard let index = firstIndex(of: element) else {
			return nil
		}
		return distance(from: startIndex, to: index)
	}
	
}
