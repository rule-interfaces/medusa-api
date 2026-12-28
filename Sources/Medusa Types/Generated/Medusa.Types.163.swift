public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminShippingOptionPrice: Hashable, Sendable, JSON.Coded {
        public var priceRules: [Medusa.AdminShippingOptionPriceRule]
        public var rulesCount: Double
        public var id: String
        public var title: String
        public var currencyCode: String
        public var amount: Double
        public var rawAmount: JSON
        public var minQuantity: Double
        public var maxQuantity: Double
        public var priceSetId: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            priceRules: [Medusa.AdminShippingOptionPriceRule],
            rulesCount: Double,
            id: String,
            title: String,
            currencyCode: String,
            amount: Double,
            rawAmount: JSON,
            minQuantity: Double,
            maxQuantity: Double,
            priceSetId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.priceRules = priceRules
            self.rulesCount = rulesCount
            self.id = id
            self.title = title
            self.currencyCode = currencyCode
            self.amount = amount
            self.rawAmount = rawAmount
            self.minQuantity = minQuantity
            self.maxQuantity = maxQuantity
            self.priceSetId = priceSetId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
        }
    }
}
