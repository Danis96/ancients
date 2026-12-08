//
//  JourneyModels.swift
//  ancientPlaces
//

import Foundation
import SwiftData

/// First SwiftData schema of the app. Holds only journeys and reached waypoints: no step counts.
/// The `@Model` types never leave `Persistence/`; the rest of the app sees `JourneyRecord`.
enum PilgrimSchemaV1: VersionedSchema {
    static let versionIdentifier = Schema.Version(1, 0, 0)

    static var models: [any PersistentModel.Type] {
        [Journey.self, ReachedWaypoint.self]
    }

    @Model
    final class Journey {
        var id: UUID
        var routeID: String
        /// `JourneyLength.rawValue`.
        var lengthRaw: String
        var startDate: Date
        var completedAt: Date?
        var abandonedAt: Date?
        @Relationship(deleteRule: .cascade, inverse: \ReachedWaypoint.journey)
        var reached: [ReachedWaypoint] = []

        init(id: UUID, routeID: String, lengthRaw: String, startDate: Date) {
            self.id = id
            self.routeID = routeID
            self.lengthRaw = lengthRaw
            self.startDate = startDate
        }
    }

    @Model
    final class ReachedWaypoint {
        var waypointID: String
        var reachedAt: Date
        var storyReadAt: Date?
        /// Position in reach order. Several waypoints can share one `reachedAt`, and to-many relationships are unordered.
        var sequence: Int
        var journey: Journey?

        init(waypointID: String, reachedAt: Date, sequence: Int) {
            self.waypointID = waypointID
            self.reachedAt = reachedAt
            self.sequence = sequence
        }
    }
}

typealias Journey = PilgrimSchemaV1.Journey
typealias ReachedWaypoint = PilgrimSchemaV1.ReachedWaypoint

/// No migrations yet; new schema versions add a stage here.
enum PilgrimMigrationPlan: SchemaMigrationPlan {
    static var schemas: [any VersionedSchema.Type] { [PilgrimSchemaV1.self] }
    static var stages: [MigrationStage] { [] }
}

enum PilgrimModelContainer {
    /// The app's journey store. Local only: health-derived progress never goes to iCloud (App Review 5.1.3(ii)).
    static func make(inMemory: Bool = false) throws -> ModelContainer {
        let schema = Schema(versionedSchema: PilgrimSchemaV1.self)
        let configuration = ModelConfiguration(
            "Pilgrim",
            schema: schema,
            isStoredInMemoryOnly: inMemory,
            cloudKitDatabase: .none
        )
        return try ModelContainer(for: schema, migrationPlan: PilgrimMigrationPlan.self, configurations: configuration)
    }
}
