public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchResultMetadata: Hashable, Sendable, JSON.Coded {
        public var skip: Double
        public var take: Double
        public var count: Double
        public var nextCursor: String?
        public var query: String?
        public var processingTimeMs: Double?

        public init(skip: Double, take: Double, count: Double, nextCursor: String? = nil, query: String? = nil, processingTimeMs: Double? = nil) {
            self.skip = skip
            self.take = take
            self.count = count
            self.nextCursor = nextCursor
            self.query = query
            self.processingTimeMs = processingTimeMs
        }
    }
}
