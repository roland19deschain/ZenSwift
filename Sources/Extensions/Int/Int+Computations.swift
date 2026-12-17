import Foundation

public extension Int {
	
	/// Returns the factorial of the receiver, or `nil` if the result overflows `Int`.
	///
	/// The factorial of any number greater than `20` overflows `Int`.
	/// If the receiver is negative, returns `1`.
	///
	/// ```swift
	/// 5.factorial  // 120
	/// 21.factorial // nil
	/// ```
	var factorial: Self? {
		(1...Swift.max(self, 1)).reduce(1) { (result: Int?, value: Int) -> Int? in
			guard
				let multipliedReport = result?.multipliedReportingOverflow(by: value),
				!multipliedReport.overflow
			else {
				return nil
			}
			return multipliedReport.partialValue
		}
	}
	
}
