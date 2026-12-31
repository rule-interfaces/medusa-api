public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminUpdateProductVariantPrice: Hashable, Sendable, JSON.Coded {
        public var currencyCode: String?
        public var amount: Double?
        public var minQuantity: Double?
        public var maxQuantity: Double?
        public var rules: JSON?
        public var id: String?

        public init(currencyCode: String? = nil, amount: Double? = nil, minQuantity: Double? = nil, maxQuantity: Double? = nil, rules: JSON? = nil, id: String? = nil) {
            self.currencyCode = currencyCode
            self.amount = amount
            self.minQuantity = minQuantity
            self.maxQuantity = maxQuantity
            self.rules = rules
            self.id = id
        }
    }
}
