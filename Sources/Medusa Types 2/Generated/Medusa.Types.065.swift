public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminUpdateShippingOptionPriceWithRegion: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var regionId: String?
        public var amount: Double?
        public var rules: [Medusa.PriceRule]?

        public init(id: String? = nil, regionId: String? = nil, amount: Double? = nil, rules: [Medusa.PriceRule]? = nil) {
            self.id = id
            self.regionId = regionId
            self.amount = amount
            self.rules = rules
        }
    }
}
