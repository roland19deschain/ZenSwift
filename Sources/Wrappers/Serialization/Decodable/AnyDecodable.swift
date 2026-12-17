#if canImport(Foundation)
import Foundation
#endif

/// A type-erased `Decodable` value.
///
/// The `AnyDecodable` type forwards decoding responsibilities
/// to an underlying value, hiding its specific underlying type.
///
/// You can decode mixed-type values in dictionaries
/// and other collections that require `Decodable` conformance
/// by declaring their contained type to be `AnyDecodable`:
///
/// ```swift
/// let json = """
/// {
///     "boolean": true,
///     "integer": 42,
///     "double": 3.141592653589793,
///     "string": "string",
///     "array": [1, 2, 3],
///     "nested": {
///         "a": "alpha",
///         "b": "bravo",
///         "c": "charlie"
///     },
///     "null": null
/// }
/// """.data(using: .utf8)!
///
/// let decoder = JSONDecoder()
/// let dictionary = try! decoder.decode([String: AnyDecodable].self, from: json)
/// ```
///
/// - SeeAlso: `AnyCodable`
/// - SeeAlso: `AnyEncodable`
@frozen public struct AnyDecodable: Decodable, AnyDecodableProtocol {
	
	// MARK: - Stored Properties
	
	/// The underlying value.
	///
	/// A missing value is stored as `Void`, a decoded `null` is stored as `NSNull`.
	public let value: Any
	
	// MARK: - Life Cycle
	
	/// Creates a type-erased value that wraps the given value.
	///
	/// - Parameter value: The value to wrap, or `nil` to wrap a missing value.
	public init<T>(_ value: T?) {
		self.value = value ?? ()
	}
	
}

// MARK: - Equatable

extension AnyDecodable: Equatable {
	
	public static func == (lhs: AnyDecodable, rhs: AnyDecodable) -> Bool {
		switch (lhs.value, rhs.value) {
#if canImport(Foundation)
		case is (NSNull, NSNull), is (Void, Void):
			return true
#endif
		case let (lhs as Bool, rhs as Bool):
			return lhs == rhs
		case let (lhs as Int, rhs as Int):
			return lhs == rhs
		case let (lhs as Int8, rhs as Int8):
			return lhs == rhs
		case let (lhs as Int16, rhs as Int16):
			return lhs == rhs
		case let (lhs as Int32, rhs as Int32):
			return lhs == rhs
		case let (lhs as Int64, rhs as Int64):
			return lhs == rhs
		case let (lhs as UInt, rhs as UInt):
			return lhs == rhs
		case let (lhs as UInt8, rhs as UInt8):
			return lhs == rhs
		case let (lhs as UInt16, rhs as UInt16):
			return lhs == rhs
		case let (lhs as UInt32, rhs as UInt32):
			return lhs == rhs
		case let (lhs as UInt64, rhs as UInt64):
			return lhs == rhs
		case let (lhs as Float, rhs as Float):
			return lhs == rhs
		case let (lhs as Double, rhs as Double):
			return lhs == rhs
		case let (lhs as String, rhs as String):
			return lhs == rhs
		case let (lhs as [String: AnyDecodable], rhs as [String: AnyDecodable]):
			return lhs == rhs
		case let (lhs as [AnyDecodable], rhs as [AnyDecodable]):
			return lhs == rhs
		default:
			return false
		}
	}
	
}

// MARK: - Hashable

extension AnyDecodable: Hashable {
	
	public func hash(into hasher: inout Hasher) {
		switch value {
		case let value as Bool:
			hasher.combine(value)
		case let value as Int:
			hasher.combine(value)
		case let value as Int8:
			hasher.combine(value)
		case let value as Int16:
			hasher.combine(value)
		case let value as Int32:
			hasher.combine(value)
		case let value as Int64:
			hasher.combine(value)
		case let value as UInt:
			hasher.combine(value)
		case let value as UInt8:
			hasher.combine(value)
		case let value as UInt16:
			hasher.combine(value)
		case let value as UInt32:
			hasher.combine(value)
		case let value as UInt64:
			hasher.combine(value)
		case let value as Float:
			hasher.combine(value)
		case let value as Double:
			hasher.combine(value)
		case let value as String:
			hasher.combine(value)
		case let value as [String: AnyDecodable]:
			hasher.combine(value)
		case let value as [AnyDecodable]:
			hasher.combine(value)
		default:
			break
		}
	}
	
}

// MARK: - CustomStringConvertible

extension AnyDecodable: CustomStringConvertible {
	
	public var description: String {
		switch value {
		case is Void:
			return String(describing: nil as Any?)
		case let value as CustomStringConvertible:
			return value.description
		default:
			return String(describing: value)
		}
	}
	
}

// MARK: - CustomDebugStringConvertible

extension AnyDecodable: CustomDebugStringConvertible {
	
	public var debugDescription: String {
		switch value {
		case let value as CustomDebugStringConvertible:
			return "AnyDecodable(\(value.debugDescription))"
		default:
			return "AnyDecodable(\(description))"
		}
	}
	
}
