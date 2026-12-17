import Foundation

/// A class wrapper that gives reference semantics to a value of any type.
public final class Reference<T> {
	
	// MARK: - Stored Properties
	
	/// The wrapped value.
	public var value: T
	
	// MARK: - Life Cycle
	
	/// Creates a reference that wraps the given value.
	///
	/// - Parameter value: The value to wrap.
	public init(_ value: T) {
		self.value = value
	}
	
}
