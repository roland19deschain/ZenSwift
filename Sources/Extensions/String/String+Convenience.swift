import Foundation

public extension String {
	
	/// Returns the string if it is not empty, otherwise `nil`.
	var notEmpty: String? {
		isEmpty ? nil : self
	}
	
	/// Returns an integer parsed from the receiver as a hexadecimal number, or `nil` if it is not possible.
	///
	/// ```swift
	/// "ff".hex // 255
	/// ```
	var hex: Int? {
		Int(self, radix: 16)
	}
	
}
