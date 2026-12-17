import Foundation

public extension Comparable {
	
	/// Returns the value clamped to the given interval.
	///
	/// If the value is out of bounds, the nearest boundary is returned.
	///
	/// ```swift
	/// 15.clamped(to: 0...10) // 10
	/// (-5).clamped(to: 0...10) // 0
	/// ```
	///
	/// - Parameter limits: The closed range to clamp the value to.
	/// - Returns: The value limited to `limits`.
	func clamped(to limits: ClosedRange<Self>) -> Self {
		min(max(self, limits.lowerBound), limits.upperBound)
	}
	
}
