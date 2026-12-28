public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminProductResponse: Hashable, Sendable, JSON.Coded {
        public var product: Medusa.AdminProduct

        @inline(never)
        public init(product: Medusa.AdminProduct) {
            self.product = product
        }
    }
}
