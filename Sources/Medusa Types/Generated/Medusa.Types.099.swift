public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreProductOptionResponse: Hashable, Sendable, JSON.Coded {
        public var productOption: Medusa.StoreProductOption

        public init(productOption: Medusa.StoreProductOption) {
            self.productOption = productOption
        }
    }
}
