public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreProductListResponse: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var products: [Medusa.StoreProduct]
        public var estimateCount: Double?

        public init(limit: Double, offset: Double, count: Double, products: [Medusa.StoreProduct], estimateCount: Double? = nil) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.products = products
            self.estimateCount = estimateCount
        }
    }
}
