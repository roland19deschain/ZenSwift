import Foundation

public extension Encodable {
	
	/// Returns `self` as JSON-encoded data, or `nil` if encoding fails.
	var jsonData: Data? {
		try? JSONEncoder().encode(self)
	}
	
	/// Returns a JSON-encoded UTF-8 string representation of `self`, or `nil` if encoding fails.
	var jsonRepresentation: String? {
		guard let jsonData else {
			return nil
		}
		return String(
			data: jsonData,
			encoding: .utf8
		)
	}
	
	/// Returns a dictionary representation of `self`.
	///
	/// Returns an empty dictionary if encoding fails
	/// or `self` is not encoded as a JSON object.
	var dictionaryRepresentation: [String: Any] {
		guard
			let data = try? JSONEncoder().encode(self),
			let dictionary = try? JSONSerialization.jsonObject(
				with: data
			) as? [String: Any]
		else {
			return [:]
		}
		return dictionary
	}
	
}
