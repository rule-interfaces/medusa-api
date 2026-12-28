public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminFulfillmentProviderOptionsListResponse: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var fulfillmentOptions: [Medusa.AdminFulfillmentProviderOption]
        public var estimateCount: Double?

        public init(limit: Double, offset: Double, count: Double, fulfillmentOptions: [Medusa.AdminFulfillmentProviderOption], estimateCount: Double? = nil) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.fulfillmentOptions = fulfillmentOptions
            self.estimateCount = estimateCount
        }
    }
}
