public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminBatchPropertyLabelResponse: Hashable, Sendable, JSON.Coded {
        public var created: [Medusa.AdminPropertyLabel]
        public var updated: [Medusa.AdminPropertyLabel]
        public var deleted: [Medusa.AdminBatchPropertyLabelResponse.Deleted]

        public init(created: [Medusa.AdminPropertyLabel], updated: [Medusa.AdminPropertyLabel], deleted: [Medusa.AdminBatchPropertyLabelResponse.Deleted]) {
            self.created = created
            self.updated = updated
            self.deleted = deleted
        }
    }
}

extension Medusa.AdminBatchPropertyLabelResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deleted: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool

        public init(id: String, object: String, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}
