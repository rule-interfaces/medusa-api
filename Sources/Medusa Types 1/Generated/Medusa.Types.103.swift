public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminSearchIndexDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool
        public var deletedVersions: Double

        public init(id: String, object: String, deleted: Bool, deletedVersions: Double) {
            self.id = id
            self.object = object
            self.deleted = deleted
            self.deletedVersions = deletedVersions
        }
    }
}
