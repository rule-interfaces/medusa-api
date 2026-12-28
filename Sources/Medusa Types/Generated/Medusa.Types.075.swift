public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminTranslationsBatchResponse: Hashable, Sendable, JSON.Coded {
        public var created: [Medusa.AdminTranslation]
        public var updated: [Medusa.AdminTranslation]
        public var deleted: Medusa.AdminTranslationsBatchResponse.Deleted

        public init(created: [Medusa.AdminTranslation], updated: [Medusa.AdminTranslation], deleted: Medusa.AdminTranslationsBatchResponse.Deleted) {
            self.created = created
            self.updated = updated
            self.deleted = deleted
        }
    }
}

extension Medusa.AdminTranslationsBatchResponse {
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
