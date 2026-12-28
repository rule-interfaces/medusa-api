public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminUpdateTranslationSettings: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var entityType: String?
        public var fields: [String]?
        public var isActive: Bool?

        public init(id: String, entityType: String? = nil, fields: [String]? = nil, isActive: Bool? = nil) {
            self.id = id
            self.entityType = entityType
            self.fields = fields
            self.isActive = isActive
        }
    }
}
