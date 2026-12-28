public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminCreateProductVariantPrice: Hashable, Sendable, JSON.Coded {
        public var currencyCode: String
        public var amount: Double
        public var minQuantity: Double?
        public var maxQuantity: Double?
        public var rules: JSON?

        public init(currencyCode: String, amount: Double, minQuantity: Double? = nil, maxQuantity: Double? = nil, rules: JSON? = nil) {
            self.currencyCode = currencyCode
            self.amount = amount
            self.minQuantity = minQuantity
            self.maxQuantity = maxQuantity
            self.rules = rules
        }
    }
}
