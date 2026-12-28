public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminSearchIndexField: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var searchable: Bool
        public var filterable: Bool
        public var sortable: Bool
        public var facetable: Bool

        public init(name: String, type: String, searchable: Bool, filterable: Bool, sortable: Bool, facetable: Bool) {
            self.name = name
            self.type = type
            self.searchable = searchable
            self.filterable = filterable
            self.sortable = sortable
            self.facetable = facetable
        }
    }
}
