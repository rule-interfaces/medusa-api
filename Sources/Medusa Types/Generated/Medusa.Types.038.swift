public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminProductTypeResponse: Hashable, Sendable, JSON.Coded {
        public var productType: Medusa.AdminProductType

        public init(productType: Medusa.AdminProductType) {
            self.productType = productType
        }
    }
}
