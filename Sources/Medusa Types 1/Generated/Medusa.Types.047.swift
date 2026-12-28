public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminLocaleListResponse: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var locales: [Medusa.AdminLocale]
        public var estimateCount: Double?

        public init(limit: Double, offset: Double, count: Double, locales: [Medusa.AdminLocale], estimateCount: Double? = nil) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.locales = locales
            self.estimateCount = estimateCount
        }
    }
}
