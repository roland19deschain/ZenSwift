import Foundation

public extension FloatingPoint {
	
	/// Returns a Boolean value indicating whether the value is approximately equal
	/// to the given value within the specified tolerance.
	///
	/// `NaN` is never equal to anything, infinities are equal only to infinities of the same sign.
	///
	/// ```swift
	/// (0.1 + 0.2).isAlmostEqual(0.3) // true
	/// ```
	///
	/// - Parameters:
	///   - value: The value to compare with `self`.
	///   - tolerance: The tolerance to use for the comparison.
	///     Must be in the `[.ulpOfOne, 1)` range.
	/// - Returns: `true` if `self` is almost equal to `value`, otherwise `false`.
	func isAlmostEqual(
		_ value: Self,
		tolerance: Self = Self.ulpOfOne.squareRoot()
	) -> Bool {
		assert(
			tolerance >= .ulpOfOne && tolerance < 1,
			"tolerance should be in [.ulpOfOne, 1)"
		)
		guard !isNaN && !value.isNaN else {
			return false
		}
		guard isFinite && value.isFinite else {
			return isInfinite && value.isInfinite
			? self == value
			: false
		}
		return abs(self - value) <= tolerance
	}
	
}
