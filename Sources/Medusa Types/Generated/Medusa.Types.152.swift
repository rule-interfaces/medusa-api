public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StorePrice: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var currencyCode: String
        public var amount: Double
        public var minQuantity: Double
        public var maxQuantity: Double
        public var priceRules: [Medusa.StorePriceRule]?

        public init(id: String, currencyCode: String, amount: Double, minQuantity: Double, maxQuantity: Double, priceRules: [Medusa.StorePriceRule]? = nil) {
            self.id = id
            self.currencyCode = currencyCode
            self.amount = amount
            self.minQuantity = minQuantity
            self.maxQuantity = maxQuantity
            self.priceRules = priceRules
        }
    }
}
