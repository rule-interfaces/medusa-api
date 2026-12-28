public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminCreateTranslationSettings: Hashable, Sendable, JSON.Coded {
        public var entityType: String
        public var fields: [String]
        public var isActive: Bool?

        public init(entityType: String, fields: [String], isActive: Bool? = nil) {
            self.entityType = entityType
            self.fields = fields
            self.isActive = isActive
        }
    }
}
