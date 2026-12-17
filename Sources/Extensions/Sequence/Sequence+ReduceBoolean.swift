import Foundation

public extension Sequence where Iterator.Element == Bool {
	
	/// Returns `true` if all elements of the sequence are `true`, or if the sequence is empty.
	var allTrue: Bool {
		reduce(true) { $0 && $1}
	}
	
	/// Returns `true` if all elements of the sequence are `false`, or if the sequence is empty.
	var allFalse: Bool {
		reduce(true) { $0 && !$1 }
	}
	
	/// Returns `true` if at least one element of the sequence is `true`.
	var anyTrue: Bool {
		reduce(false) { $0 || $1 }
	}
	
	/// Returns `true` if at least one element of the sequence is `false`.
	var anyFalse: Bool {
		reduce(false) { $0 || !$1 }
	}
	
}
