import Foundation

public extension String {
	
	/// Returns a URL created from the string, or `nil` if the string is not a valid URL.
	var url: URL? {
		URL(string: self)
	}
	
	/// Returns a Boolean value indicating whether the string is a valid link.
	///
	/// The detected link must cover the whole string.
	var isValidURL: Bool {
		guard
			let detector = try? NSDataDetector(
				types: NSTextCheckingResult.CheckingType.link.rawValue
			),
			let match = detector.firstMatch(
				in: self,
				options: [],
				range: NSRange(location: 0, length: utf16.count)
			)
		else {
			return false
		}
		return match.range.length == utf16.count
	}
	
	/// Returns a URL created from the string if it is not a file URL, otherwise `nil`.
	var webUrl: URL? {
		guard let url, !url.isFileURL else {
			return nil
		}
		return url
	}
	
	/// Returns a URL created from the string if it is a file URL, otherwise `nil`.
	var fileUrl: URL? {
		guard let url, url.isFileURL else {
			return nil
		}
		return url
	}
	
	/// Returns an array of URLs detected in the string.
	///
	/// ```swift
	/// "Visit https://swift.org".detectedURLs // [https://swift.org]
	/// ```
	var detectedURLs: [URL] {
		let checkingType: NSTextCheckingResult.CheckingType = .link
		guard let detector = try? NSDataDetector(
			types: checkingType.rawValue
		) else {
			return []
		}
		return detector.matches(
			in: self,
			options: [],
			range: NSRange(location: 0, length: utf16.count)
		).compactMap {
			$0.resultType == checkingType ? $0.url : nil
		}
	}
	
	/// Enumerates URLs detected in the string.
	///
	/// The enumeration may be interrupted by setting the `stop` flag to `true`.
	///
	/// ```swift
	/// text.detectURLs { url, stop in
	///     if url == needle {
	///         stop.pointee = true
	///     }
	/// }
	/// ```
	///
	/// - Parameter handler: A closure that takes a detected URL and a reference
	///   to a Boolean value that stops the enumeration when set to `true`.
	func detectURLs(
		handler: @escaping (URL, UnsafeMutablePointer<ObjCBool>) -> Void
	) {
		let checkingType: NSTextCheckingResult.CheckingType = .link
		guard let dataDetector = try? NSDataDetector(
			types: checkingType.rawValue
		) else {
			return
		}
		dataDetector.enumerateMatches(
			in: self,
			options: [],
			range: NSRange(location: 0, length: utf16.count)
		) { result, flags, stop in
			guard
				let result,
				let url = result.url,
				result.resultType == checkingType
			else {
				return
			}
			handler(url, stop)
		}
	}
	
}
