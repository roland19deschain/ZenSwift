import Foundation

public extension Array where Element: Equatable {
	
	/// Removes the first occurrence of the specified element.
	///
	/// - Parameter item: The element to remove.
	mutating func remove(_ item: Element) {
		if let index = firstIndex(of: item) {
			remove(at: index)
		}
	}
	
	/// Removes the first occurrence of each of the specified elements.
	///
	/// - Parameter items: The elements to remove.
	mutating func remove(_ items: [Element]) {
		for item in items {
			remove(item)
		}
	}
	
}
