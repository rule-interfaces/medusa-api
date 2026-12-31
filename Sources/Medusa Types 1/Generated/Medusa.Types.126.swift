public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminBatchTranslationSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var created: [Medusa.AdminTranslationSettings]
        public var updated: [Medusa.AdminTranslationSettings]
        public var deleted: Medusa.AdminBatchTranslationSettingsResponse.Deleted

        public init(created: [Medusa.AdminTranslationSettings], updated: [Medusa.AdminTranslationSettings], deleted: Medusa.AdminBatchTranslationSettingsResponse.Deleted) {
            self.created = created
            self.updated = updated
            self.deleted = deleted
        }
    }
}

extension Medusa.AdminBatchTranslationSettingsResponse {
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
