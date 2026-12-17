import Foundation

public extension Array where Element: Equatable {
	
	/// Returns the element that follows the first occurrence of the given element.
	///
	/// ```swift
	/// [1, 2, 3].next(2) // 3
	/// [1, 2, 3].next(3) // nil
	/// ```
	///
	/// - Parameter item: The element to search for.
	/// - Returns: The element after `item`, or `nil` if `item` is not found
	///   or is the last element of the array.
	func next(_ item: Element) -> Element? {
		neighbor(of: item, step: 1, offset:+)
	}
	
	/// Returns the element that precedes the first occurrence of the given element.
	///
	/// ```swift
	/// [1, 2, 3].previous(2) // 1
	/// [1, 2, 3].previous(1) // nil
	/// ```
	///
	/// - Parameter item: The element to search for.
	/// - Returns: The element before `item`, or `nil` if `item` is not found
	///   or is the first element of the array.
	func previous(_ item: Element) -> Element? {
		neighbor(of: item, step: 1, offset:-)
	}
	
	private func neighbor(
		of item: Element,
		step: Int,
		offset: (Int, Int) -> Int
	) -> Element? {
		guard
			let index = firstIndex(of: item),
			indices.contains(offset(index, step))
		else {
			return nil
		}
		return self[offset(index, step)]
	}
	
}
