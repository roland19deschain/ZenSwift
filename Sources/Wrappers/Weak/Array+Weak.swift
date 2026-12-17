import Foundation

public extension Array where Element == Weak<AnyObject> {
	
	/// Removes all `Weak` wrappers whose value has been deallocated.
	mutating func cleanUp() {
		self = filter {
			$0.value != nil
		}
	}
	
	/// Returns all elements except `Weak` wrappers whose value has been deallocated.
	func cleanedUp() -> Self {
		filter {
			$0.value != nil
		}
	}
	
	/// Removes all `Weak` wrappers that contain the given `value`.
	///
	/// - Parameter value: The object to remove, compared by identity.
	mutating func removeAll(_ value: AnyObject) {
		removeAll {
			$0.value === value
		}
	}
	
	/// Adds a new `Weak` wrapper with the given `value` at the end of the array,
	/// if it doesn't already contain one.
	///
	/// - Parameter value: The object to append, compared by identity.
	mutating func append(value: AnyObject) {
		guard !contains(value) else {
			return
		}
		append(Weak(value))
	}
	
	/// Returns a Boolean value indicating whether the array contains
	/// a `Weak` wrapper with the given `value`.
	///
	/// - Parameter value: The object to search for, compared by identity.
	/// - Returns: `true` if the array contains a wrapper with `value`, otherwise `false`.
	func contains(_ value: AnyObject) -> Bool {
		contains {
			$0.value === value
		}
	}
	
	/// Calls the given closure on each wrapped value that can be cast to `T`,
	/// in the same order as a `for-in` loop.
	///
	/// ```swift
	/// observers.forEachValue { (observer: Observer) in
	///     observer.update()
	/// }
	/// ```
	///
	/// - Parameter body: A closure that takes a wrapped value cast to `T`.
	func forEachValue<T>(_ body: (T) -> Void) {
		forEach {
			($0.value as? T).map(body)
		}
	}
	
}
