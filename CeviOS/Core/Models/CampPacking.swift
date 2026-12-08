import Foundation

// MARK: Packing list (Packliste)

/// The state of a point in the own copy of the list.
nonisolated enum CampPackingState: String, Codable, Sendable {
    case open = "offen"
    case checked = "abgehakt"
    /// The person took the point off the own list.
    case removed = "entfernt"
}

/// A point of the template of the camp leadership. `state` is the own state; it is missing in the answer to writing the template.
nonisolated struct CampPackingPoint: Codable, Equatable, Identifiable, Sendable {
    let id: UUID
    let version: Int
    let section: String
    let text: String
    /// Only for roles that may read confidential points.
    let leadershipOnly: Bool
    let order: Int
    let state: CampPackingState?

    enum CodingKeys: String, CodingKey {
        case id, version, text, section = "abschnitt", leadershipOnly = "nurLagerleitung", order = "reihenfolge", state = "zustand"
    }
}

/// A point the person added. Only the person sees it, not even the camp leadership. No version: nobody else writes it.
nonisolated struct CampOwnPackingPoint: Codable, Equatable, Identifiable, Sendable {
    let id: UUID
    let section: String
    let text: String
    let checked: Bool
    let order: Int

    enum CodingKeys: String, CodingKey { case id, text, section = "abschnitt", checked = "abgehakt", order = "reihenfolge" }
}

/// The own copy of the packing list: the template with the own state, and the own points.
nonisolated struct CampPackingList: Codable, Equatable, Sendable {
    let points: [CampPackingPoint]
    let own: [CampOwnPackingPoint]

    enum CodingKeys: String, CodingKey { case points = "punkte", own = "eigene" }
}

nonisolated struct CampPackingStateBody: Codable, Equatable, Sendable {
    let state: CampPackingState

    enum CodingKeys: String, CodingKey { case state = "zustand" }
}

nonisolated struct CampPackingStateResult: Codable, Equatable, Identifiable, Sendable {
    let id: UUID
    let state: CampPackingState

    enum CodingKeys: String, CodingKey { case id, state = "zustand" }
}

nonisolated struct CampPackingPointCreate: Encodable, Sendable {
    /// Up to 100 characters.
    var section: String
    /// Up to 300 characters.
    var text: String
    var leadershipOnly: Bool?
    var order: Int?

    enum CodingKeys: String, CodingKey { case text, section = "abschnitt", leadershipOnly = "nurLagerleitung", order = "reihenfolge" }
}

nonisolated struct CampPackingPointPatch: Encodable, Sendable {
    let version: Int
    var section: String?
    var text: String?
    var leadershipOnly: Bool?
    var order: Int?

    enum CodingKeys: String, CodingKey { case version, text, section = "abschnitt", leadershipOnly = "nurLagerleitung", order = "reihenfolge" }
}

nonisolated struct CampOwnPackingPointCreate: Encodable, Sendable {
    var section: String
    var text: String
    var order: Int?

    enum CodingKeys: String, CodingKey { case text, section = "abschnitt", order = "reihenfolge" }
}

nonisolated struct CampOwnPackingPointPatch: Encodable, Sendable {
    var section: String?
    var text: String?
    var order: Int?
    var checked: Bool?

    enum CodingKeys: String, CodingKey { case text, section = "abschnitt", order = "reihenfolge", checked = "abgehakt" }
}
