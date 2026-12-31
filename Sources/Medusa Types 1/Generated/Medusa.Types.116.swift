public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminUpdateStoreSupportedCurrency: Hashable, Sendable, JSON.Coded {
        public var currencyCode: String
        public var isDefault: Bool?
        public var isTaxInclusive: Bool?

        public init(currencyCode: String, isDefault: Bool? = nil, isTaxInclusive: Bool? = nil) {
            self.currencyCode = currencyCode
            self.isDefault = isDefault
            self.isTaxInclusive = isTaxInclusive
        }
    }
}
