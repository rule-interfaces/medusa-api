public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminShippingOptionResponse: Hashable, Sendable, JSON.Coded {
        public var shippingOption: Medusa.AdminShippingOption

        public init(shippingOption: Medusa.AdminShippingOption) {
            self.shippingOption = shippingOption
        }
    }
}
