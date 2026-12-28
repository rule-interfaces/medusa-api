public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminCreatePriceListPrice: Hashable, Sendable, JSON.Coded {
        public var currencyCode: String
        public var amount: Double
        public var variantId: String
        public var minQuantity: Double?
        public var maxQuantity: Double?
        public var rules: JSON?

        public init(currencyCode: String, amount: Double, variantId: String, minQuantity: Double? = nil, maxQuantity: Double? = nil, rules: JSON? = nil) {
            self.currencyCode = currencyCode
            self.amount = amount
            self.variantId = variantId
            self.minQuantity = minQuantity
            self.maxQuantity = maxQuantity
            self.rules = rules
        }
    }
}
