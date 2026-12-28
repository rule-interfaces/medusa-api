public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminPriceListPriceListResponse: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var prices: [Medusa.AdminPrice]
        public var estimateCount: Double?

        public init(limit: Double, offset: Double, count: Double, prices: [Medusa.AdminPrice], estimateCount: Double? = nil) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.prices = prices
            self.estimateCount = estimateCount
        }
    }
}
