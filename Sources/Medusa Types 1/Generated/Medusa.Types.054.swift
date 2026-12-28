public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminPriceListBatchResponse: Hashable, Sendable, JSON.Coded {
        public var created: [Medusa.AdminPrice]
        public var updated: [Medusa.AdminPrice]
        public var deleted: Medusa.AdminPriceListBatchResponse.Deleted

        public init(created: [Medusa.AdminPrice], updated: [Medusa.AdminPrice], deleted: Medusa.AdminPriceListBatchResponse.Deleted) {
            self.created = created
            self.updated = updated
            self.deleted = deleted
        }
    }
}

extension Medusa.AdminPriceListBatchResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deleted: Hashable, Sendable, JSON.Coded {
        public var ids: [String]
        public var object: String
        public var deleted: Bool

        public init(ids: [String], object: String, deleted: Bool) {
            self.ids = ids
            self.object = object
            self.deleted = deleted
        }
    }
}
