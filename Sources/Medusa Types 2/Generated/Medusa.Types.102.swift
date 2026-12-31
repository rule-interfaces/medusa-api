public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreProductTagResponse: Hashable, Sendable, JSON.Coded {
        public var productTag: Medusa.StoreProductTag

        public init(productTag: Medusa.StoreProductTag) {
            self.productTag = productTag
        }
    }
}
