public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminUpdateProductOption: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var values: [String]?
        public var id: String?
        public var ranks: JSON?
        public var isExclusive: Bool?
        public var metadata: JSON?

        public init(title: String? = nil, values: [String]? = nil, id: String? = nil, ranks: JSON? = nil, isExclusive: Bool? = nil, metadata: JSON? = nil) {
            self.title = title
            self.values = values
            self.id = id
            self.ranks = ranks
            self.isExclusive = isExclusive
            self.metadata = metadata
        }
    }
}
