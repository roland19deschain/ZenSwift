import Foundation

/// A value type that stores its value in a heap-allocated reference
/// and implements copy-on-write semantics.
///
/// Copies of the box share the same storage until one of them is mutated.
public struct ReferenceBox<T> {
	
	// MARK: - Stored Properties
	
	/// The wrapped value.
	///
	/// Setting a new value copies the storage if it is shared with other boxes.
	public var value: T {
		get {
			reference.value
		}
		set {
			// COW (Copy-on-write) implementation
			if isKnownUniquelyReferenced(&reference) {
				reference.value = newValue
			} else {
				reference = Reference(newValue)
			}
		}
	}
	private var reference: Reference<T>
	
	// MARK: - Life Cycle
	
	/// Creates a box that stores the given value.
	///
	/// - Parameter initialValue: The initial value to store.
	public init(initialValue: T) {
		reference = Reference(initialValue)
	}
	
}

// MARK: - Sendable

// `ReferenceBox` is a copy-on-write type, like the standard library collections:
// the shared storage is mutated only when it is uniquely referenced,
// otherwise it is copied first, so copies on different threads never race.
extension ReferenceBox: @unchecked Sendable where T: Sendable {}
