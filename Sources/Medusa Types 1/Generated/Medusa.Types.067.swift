public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminProductOptionResponse: Hashable, Sendable, JSON.Coded {
        public var productOption: Medusa.AdminProductOption

        public init(productOption: Medusa.AdminProductOption) {
            self.productOption = productOption
        }
    }
}
