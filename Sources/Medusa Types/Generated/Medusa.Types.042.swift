public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminBatchProductResponse: Hashable, Sendable, JSON.Coded {
        public var created: [Medusa.AdminProduct]
        public var updated: [Medusa.AdminProduct]
        public var deleted: Medusa.AdminBatchProductResponse.Deleted

        public init(created: [Medusa.AdminProduct], updated: [Medusa.AdminProduct], deleted: Medusa.AdminBatchProductResponse.Deleted) {
            self.created = created
            self.updated = updated
            self.deleted = deleted
        }
    }
}

extension Medusa.AdminBatchProductResponse {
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
