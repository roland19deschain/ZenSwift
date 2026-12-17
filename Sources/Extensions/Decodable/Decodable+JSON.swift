import Foundation

public extension Decodable {
	
	/// Creates a new instance by decoding from the given JSON string.
	///
	/// The string is decoded with a default `JSONDecoder` using UTF-8 encoding.
	/// The initializer fails if decoding fails.
	///
	/// - Parameter jsonRepresentation: A JSON string to decode the instance from.
	init?(jsonRepresentation: String) {
		guard let value = try? JSONDecoder().decode(
			Self.self,
			from: Data(jsonRepresentation.utf8)
		) else {
			return nil
		}
		self = value
	}
	
}
