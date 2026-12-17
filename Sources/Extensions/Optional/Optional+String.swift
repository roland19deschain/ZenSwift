import Foundation

public extension Optional where Wrapped == String {
	
	/// Returns the wrapped string, or an empty string if there is no value.
	var orEmpty: String {
		self ?? ""
	}
	
}
