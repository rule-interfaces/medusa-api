public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchPagination: Hashable, Sendable, JSON.Coded {
        public var skip: Double?
        public var take: Double?
        public var order: JSON?
        public var cursor: String?

        public init(skip: Double? = nil, take: Double? = nil, order: JSON? = nil, cursor: String? = nil) {
            self.skip = skip
            self.take = take
            self.order = order
            self.cursor = cursor
        }
    }
}
