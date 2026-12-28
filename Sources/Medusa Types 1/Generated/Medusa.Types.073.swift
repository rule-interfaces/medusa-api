public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminCreateProductOption: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var values: [String]
        public var ranks: JSON?
        public var isExclusive: Bool?

        public init(title: String, values: [String], ranks: JSON? = nil, isExclusive: Bool? = nil) {
            self.title = title
            self.values = values
            self.ranks = ranks
            self.isExclusive = isExclusive
        }
    }
}
