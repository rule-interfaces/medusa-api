public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreProductCategoryResponse: Hashable, Sendable, JSON.Coded {
        public var productCategory: Medusa.StoreProductCategory

        public init(productCategory: Medusa.StoreProductCategory) {
            self.productCategory = productCategory
        }
    }
}
