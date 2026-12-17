import Foundation

// MARK: - Minute

public extension FloatingPoint {
	
	/// Returns the number of seconds in a minute.
	static var minute: Self { 60 }
	
	/// Returns the number of seconds in the specified number of minutes.
	///
	/// - Parameter number: The number of minutes to count seconds in.
	/// - Returns: The number of seconds.
	static func minutes(_ number: Self) -> Self {
		minute * number
	}
	
}

// MARK: - Hour

public extension FloatingPoint {
	
	/// Returns the number of seconds in an hour.
	static var hour: Self { minute * 60 }
	
	/// Returns the number of seconds in the specified number of hours.
	///
	/// - Parameter number: The number of hours to count seconds in.
	/// - Returns: The number of seconds.
	static func hours(_ number: Self) -> Self {
		hour * number
	}
	
}

// MARK: - Day

public extension FloatingPoint {
	
	/// Returns the number of seconds in a day.
	static var day: Self { hour * 24 }
	
	/// Returns the number of seconds in the specified number of days.
	///
	/// - Parameter number: The number of days to count seconds in.
	/// - Returns: The number of seconds.
	static func days(_ number: Self) -> Self {
		day * number
	}
	
}

// MARK: - Week

public extension FloatingPoint {
	
	/// Returns the number of seconds in a week.
	static var week: Self { day * 7 }
	
	/// Returns the number of seconds in the specified number of weeks.
	///
	/// - Parameter number: The number of weeks to count seconds in.
	/// - Returns: The number of seconds.
	static func weeks(_ number: Self) -> Self {
		week * number
	}
	
}
