public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminBatchProductVariantResponse: Hashable, Sendable, JSON.Coded {
        public var created: [Medusa.AdminProductVariant]
        public var updated: [Medusa.AdminProductVariant]
        public var deleted: Medusa.AdminBatchProductVariantResponse.Deleted

        public init(created: [Medusa.AdminProductVariant], updated: [Medusa.AdminProductVariant], deleted: Medusa.AdminBatchProductVariantResponse.Deleted) {
            self.created = created
            self.updated = updated
            self.deleted = deleted
        }
    }
}

extension Medusa.AdminBatchProductVariantResponse {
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
