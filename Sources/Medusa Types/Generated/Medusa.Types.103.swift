public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreProductTypeResponse: Hashable, Sendable, JSON.Coded {
        public var productType: Medusa.StoreProductType

        public init(productType: Medusa.StoreProductType) {
            self.productType = productType
        }
    }
}
