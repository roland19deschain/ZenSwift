import Foundation

public extension FloatingPoint {
	
	/// Returns the value converted from degrees to radians.
	///
	/// ```swift
	/// 180.0.radians // 3.141592653589793
	/// ```
	var radians: Self {
		self * .pi / 180
	}
	
	/// Returns the value converted from radians to degrees.
	///
	/// ```swift
	/// Double.pi.degrees // 180.0
	/// ```
	var degrees: Self {
		self * 180 / .pi
	}
	
}
