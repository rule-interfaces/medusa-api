public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminFulfillmentProviderListResponse: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var fulfillmentProviders: [Medusa.AdminFulfillmentProvider]
        public var estimateCount: Double?

        public init(limit: Double, offset: Double, count: Double, fulfillmentProviders: [Medusa.AdminFulfillmentProvider], estimateCount: Double? = nil) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.fulfillmentProviders = fulfillmentProviders
            self.estimateCount = estimateCount
        }
    }
}
