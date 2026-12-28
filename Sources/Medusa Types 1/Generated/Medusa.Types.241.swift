public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationshipFilterConfig: Hashable, Sendable, JSON.Coded {
        public var entity: String
        public var valueField: String
        public var displayField: String
        public var multiple: Bool
        public var endpoint: String
        public var filterKey: String?

        public init(entity: String, valueField: String, displayField: String, multiple: Bool, endpoint: String, filterKey: String? = nil) {
            self.entity = entity
            self.valueField = valueField
            self.displayField = displayField
            self.multiple = multiple
            self.endpoint = endpoint
            self.filterKey = filterKey
        }
    }
}
