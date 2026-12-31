public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreAddCartShippingMethodsBase: Hashable, Sendable, JSON.Coded {
        public var optionId: String
        public var data: JSON?

        public init(optionId: String, data: JSON? = nil) {
            self.optionId = optionId
            self.data = data
        }
    }
}
