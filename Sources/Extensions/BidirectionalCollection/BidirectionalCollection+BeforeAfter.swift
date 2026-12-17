import Foundation

public extension BidirectionalCollection where Iterator.Element: Equatable {
	
	/// The type of the collection elements.
	typealias Element = Self.Iterator.Element
	
	/// Returns the element that follows the first occurrence of the given element.
	///
	/// ```swift
	/// [1, 2, 3].after(1)                 // 2
	/// [1, 2, 3].after(3)                 // nil
	/// [1, 2, 3].after(3, isLooped: true) // 1
	/// ```
	///
	/// - Parameters:
	///   - item: The element to search for.
	///   - isLooped: A Boolean value indicating whether the first element
	///     of the collection is returned for the last one.
	/// - Returns: The element after `item`, or `nil` if `item` is not found
	///   or is the last element and `isLooped` is `false`.
	func after(_ item: Element, isLooped: Bool = false) -> Element? {
		guard let itemIndex = firstIndex(of: item) else {
			return nil
		}
		let nextItemIndex = index(after: itemIndex)
		let isLastItem = nextItemIndex == endIndex
		
		if isLastItem {
			return isLooped ? first : nil
		} else {
			return self[nextItemIndex]
		}
	}
	
	/// Returns the element that precedes the first occurrence of the given element.
	///
	/// ```swift
	/// [1, 2, 3].before(2)                 // 1
	/// [1, 2, 3].before(1)                 // nil
	/// [1, 2, 3].before(1, isLooped: true) // 3
	/// ```
	///
	/// - Parameters:
	///   - item: The element to search for.
	///   - isLooped: A Boolean value indicating whether the last element
	///     of the collection is returned for the first one.
	/// - Returns: The element before `item`, or `nil` if `item` is not found
	///   or is the first element and `isLooped` is `false`.
	func before(_ item: Element, isLooped: Bool = false) -> Element? {
		guard let itemIndex = firstIndex(of: item) else {
			return nil
		}
		let previousItemIndex = index(before: itemIndex)
		let isFirstItem = itemIndex == startIndex
		
		if isFirstItem {
			return isLooped ? last : nil
		} else {
			return self[previousItemIndex]
		}
	}
	
}
