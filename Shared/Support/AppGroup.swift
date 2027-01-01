// AppGroup.swift
// Author: David M. Anderson
// Built with AI assistance (Claude, Anthropic)

import Bogenzeit
import Foundation

struct Place: Codable, Equatable, Sendable {
    var latitude: Double
    var longitude: Double

    func reading(at instant: Date) -> Reading {
        Reading(at: instant, latitude: latitude, longitude: longitude)
    }

    func solarDay(_ day: CalendarDay) -> SolarDay {
        SolarDay(day, latitude: latitude, longitude: longitude)
    }

    func duration(from start: Date, to end: Date) -> SolarDuration {
        SolarDuration(from: start, to: end, latitude: latitude, longitude: longitude)
    }
}

extension Reading {
    var place: Place { Place(latitude: latitude, longitude: longitude) }
}

/// What each app leaves for its own widgets: the coordinates in use.
enum AppGroup {
    /// Config/Bogentag.xcconfig derives the same id for the entitlements.
    static let identifier = "group.com.excelano.bogentag"

    static var defaults: UserDefaults { UserDefaults(suiteName: identifier) ?? .standard }

    private static let placeKey = "place"

    static func loadPlace() -> Place? {
        guard let data = defaults.data(forKey: placeKey) else { return nil }
        return try? JSONDecoder().decode(Place.self, from: data)
    }

    static func save(_ place: Place) {
        defaults.set(try? JSONEncoder().encode(place), forKey: placeKey)
    }

    static func forgetPlace() {
        defaults.removeObject(forKey: placeKey)
    }
}
