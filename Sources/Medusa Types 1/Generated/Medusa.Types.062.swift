public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminProductCategoryResponse: Hashable, Sendable, JSON.Coded {
        public var productCategory: Medusa.AdminProductCategory

        public init(productCategory: Medusa.AdminProductCategory) {
            self.productCategory = productCategory
        }
    }
}
