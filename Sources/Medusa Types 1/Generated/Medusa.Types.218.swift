public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchVectorOptions: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var value: [Double]?
        public var query: String?
        public var semanticRatio: Double?

        public init(field: String? = nil, value: [Double]? = nil, query: String? = nil, semanticRatio: Double? = nil) {
            self.field = field
            self.value = value
            self.query = query
            self.semanticRatio = semanticRatio
        }
    }
}
