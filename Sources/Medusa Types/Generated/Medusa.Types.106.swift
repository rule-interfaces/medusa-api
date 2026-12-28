public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreProductResponse: Hashable, Sendable, JSON.Coded {
        public var product: Medusa.StoreProduct

        @inline(never)
        public init(product: Medusa.StoreProduct) {
            self.product = product
        }
    }
}
