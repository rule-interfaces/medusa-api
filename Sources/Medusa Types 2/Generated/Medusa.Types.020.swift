public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminGiftCardsResponse: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var giftCards: [Medusa.AdminGiftCard]
        public var estimateCount: Double?

        public init(limit: Double, offset: Double, count: Double, giftCards: [Medusa.AdminGiftCard], estimateCount: Double? = nil) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.giftCards = giftCards
            self.estimateCount = estimateCount
        }
    }
}
