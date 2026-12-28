public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreShippingOptionResponse: Hashable, Sendable, JSON.Coded {
        public var shippingOption: Medusa.StoreCartShippingOption

        public init(shippingOption: Medusa.StoreCartShippingOption) {
            self.shippingOption = shippingOption
        }
    }
}
