import Foundation

public extension Optional {
	
	/// Executes the closure if there is some value.
	///
	/// ```swift
	/// optionalValue
	///     .ifSome { print("Value: \($0)") }
	///     .ifNone { print("No value") }
	/// ```
	///
	/// - Parameter handler: A closure that takes the wrapped value.
	/// - Returns: The receiver, to allow chaining calls.
	@discardableResult func ifSome(_ handler: (Wrapped) -> Void) -> Optional {
		switch self {
		case .none:
			break
		case .some(let wrapped):
			handler(wrapped)
		}
		return self
	}
	
	/// Executes the closure if there is no value.
	///
	/// - Parameter handler: A closure to execute.
	/// - Returns: The receiver, to allow chaining calls.
	@discardableResult func ifNone(_ handler: () -> Void) -> Optional {
		switch self {
		case .none:
			handler()
		case .some:
			break
		}
		return self
	}
	
}
