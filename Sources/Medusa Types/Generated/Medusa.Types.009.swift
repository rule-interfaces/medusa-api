public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminDraftOrderListResponse: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var draftOrders: [Medusa.AdminDraftOrder]
        public var estimateCount: Double?

        public init(limit: Double, offset: Double, count: Double, draftOrders: [Medusa.AdminDraftOrder], estimateCount: Double? = nil) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.draftOrders = draftOrders
            self.estimateCount = estimateCount
        }
    }
}
