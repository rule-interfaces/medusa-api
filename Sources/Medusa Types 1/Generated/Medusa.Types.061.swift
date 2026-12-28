public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminProductCategoryListResponse: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var productCategories: [Medusa.AdminProductCategory]
        public var estimateCount: Double?

        public init(limit: Double, offset: Double, count: Double, productCategories: [Medusa.AdminProductCategory], estimateCount: Double? = nil) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.productCategories = productCategories
            self.estimateCount = estimateCount
        }
    }
}
