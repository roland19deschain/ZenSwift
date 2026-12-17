import Foundation

public extension KeyPath {
	
	/// Returns the key path as a string.
	///
	/// ```swift
	/// let stringValue = (\Foo.bar).stringValue
	/// print(stringValue) // prints "bar"
	/// ```
	var stringValue: String {
		NSExpression(forKeyPath: self).keyPath
	}
	
}
