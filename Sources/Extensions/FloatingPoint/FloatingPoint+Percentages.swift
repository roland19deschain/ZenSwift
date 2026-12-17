import Foundation

public extension FloatingPoint {
	
	/// Returns the receiver's percentage of the given value.
	///
	/// ```swift
	/// 25.0.percent(of: 200) // 50.0
	/// ```
	///
	/// - Parameter argument: The value to take the percentage of.
	/// - Returns: The receiver percent of `argument`.
	func percent(of argument: Self) -> Self {
		argument * self / 100
	}
	
}
