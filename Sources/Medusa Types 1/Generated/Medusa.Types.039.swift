public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminBatchInventoryItemsLocationLevelsResponse: Hashable, Sendable, JSON.Coded {
        public var created: [Medusa.AdminInventoryLevel]?
        public var updated: [Medusa.AdminInventoryLevel]?
        public var deleted: [String]?

        public init(created: [Medusa.AdminInventoryLevel]? = nil, updated: [Medusa.AdminInventoryLevel]? = nil, deleted: [String]? = nil) {
            self.created = created
            self.updated = updated
            self.deleted = deleted
        }
    }
}
