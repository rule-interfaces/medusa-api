public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminCurrencyListResponse: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var currencies: [Medusa.AdminCurrency]
        public var estimateCount: Double?

        public init(limit: Double, offset: Double, count: Double, currencies: [Medusa.AdminCurrency], estimateCount: Double? = nil) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.currencies = currencies
            self.estimateCount = estimateCount
        }
    }
}
