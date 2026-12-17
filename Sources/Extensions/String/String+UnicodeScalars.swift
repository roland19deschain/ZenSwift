import Foundation

public extension String {
	
	/// Creates a string from the given sequence of Unicode scalars.
	///
	/// - Parameter unicodeScalars: The sequence of Unicode scalars.
	init<S: Sequence>(
		_ unicodeScalars: S
	) where S.Iterator.Element == UnicodeScalar {
		self = String(UnicodeScalarView(unicodeScalars))
	}
	
}
