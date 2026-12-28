public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreCreateReturnShipping: Hashable, Sendable, JSON.Coded {
        public var optionId: String
        public var price: Double?

        public init(optionId: String, price: Double? = nil) {
            self.optionId = optionId
            self.price = price
        }
    }
}
