import Foundation

public extension Optional {
	
	/// Casts multiple nested optionals to the specified type.
	///
	/// ```swift
	/// let result: Int???????? = 45
	/// print(result) // Optional(Optional(Optional(Optional(Optional(Optional(Optional(Optional(45))))))))
	///
	/// let unwrapped = result.unwrap(Int.self)
	/// print(unwrapped) // Optional(45)
	/// ```
	///
	/// - Parameter type: A type to cast to.
	/// - Returns: The unwrapped value cast to `type`, or `nil` if there is no value
	///   or it cannot be cast.
	func unwrap<T>(_ type: T.Type) -> T? {
		self as? T
	}
	
}

public extension Optional {
	
	/// An error thrown when unwrapping an optional fails.
	enum Error: Swift.Error {
		/// The optional has no value.
		case tryUnwrapNil
	}
	
	/// Returns the wrapped value of this instance.
	///
	/// ```swift
	/// let value = try optionalValue.tryUnwrap
	/// ```
	///
	/// - Throws: `Optional.Error.tryUnwrapNil` if there is no value.
	var tryUnwrap: Wrapped {
		get throws {
			switch self {
			case .some(let wrapped):
				return wrapped
			case .none:
				throw Error.tryUnwrapNil
			}
		}
	}
	
}
