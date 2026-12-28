public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminPricePreferenceListResponse: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var pricePreferences: [Medusa.AdminPricePreference]
        public var estimateCount: Double?

        public init(limit: Double, offset: Double, count: Double, pricePreferences: [Medusa.AdminPricePreference], estimateCount: Double? = nil) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.pricePreferences = pricePreferences
            self.estimateCount = estimateCount
        }
    }
}
