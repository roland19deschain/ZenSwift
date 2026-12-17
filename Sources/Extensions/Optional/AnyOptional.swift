import Foundation

/// A type-erased interface of `Optional`, that allows to check
/// whether a value of an unknown type is `nil`.
public protocol AnyOptional {
	/// A Boolean value indicating whether the wrapped value is `nil`.
	var isNil: Bool { get }
}

extension Optional: AnyOptional {
	/// A Boolean value indicating whether the wrapped value is `nil`.
	public var isNil: Bool { self == nil }
}
