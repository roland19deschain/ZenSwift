import Foundation

public extension Mirror {
	
	/// Iterates through all properties of the reflected subject
	/// and performs the same action on each of them.
	///
	/// ```swift
	/// Mirror(reflecting: view).reflectProperties(matchingType: UILabel.self) {
	///     $0.textColor = .red
	/// }
	/// ```
	///
	/// - Parameters:
	///   - type: The type of properties of the reflected subject which are involved.
	///   - recursively: A Boolean value indicating whether the iteration
	///     goes into nested properties.
	///   - closure: A closure that is applied to every matching property of the reflected subject.
	func reflectProperties<T>(
		matchingType type: T.Type = T.self,
		recursively: Bool = false,
		using closure: (T) -> Void
	) {
		for child in children {
			(child.value as? T).map(closure)
			
			guard recursively else {
				continue
			}
			Mirror(
				reflecting: child.value
			).reflectProperties(
				recursively: true,
				using: closure
			)
		}
	}
	
}
