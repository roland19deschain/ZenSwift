import Foundation

public extension Array {
	
	/// Returns the array of arrays, obtained by dividing
	/// the receiver into parts of a specified size.
	///
	/// The last chunk contains the remaining elements
	/// and may be smaller than `size`.
	///
	/// ```swift
	/// [1, 2, 3, 4, 5].chunked(into: 2) // [[1, 2], [3, 4], [5]]
	/// ```
	///
	/// - Parameter size: The maximum number of elements in each chunk. Must be greater than zero.
	/// - Returns: An array of consecutive chunks of the receiver.
	func chunked(into size: Int) -> [[Element]] {
		stride(
			from: 0,
			to: count,
			by: size
		).map {
			Array(self[$0 ..< Swift.min($0 + size, count)])
		}
	}
	
}
