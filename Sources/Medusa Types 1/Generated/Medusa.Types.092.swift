public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminPropertyLabelListResponse: Hashable, Sendable, JSON.Coded {
        public var propertyLabels: [Medusa.AdminPropertyLabel]
        public var count: Double
        public var offset: Double
        public var limit: Double

        public init(propertyLabels: [Medusa.AdminPropertyLabel], count: Double, offset: Double, limit: Double) {
            self.propertyLabels = propertyLabels
            self.count = count
            self.offset = offset
            self.limit = limit
        }
    }
}
