public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminProductTagResponse: Hashable, Sendable, JSON.Coded {
        public var productTag: Medusa.AdminProductTag

        public init(productTag: Medusa.AdminProductTag) {
            self.productTag = productTag
        }
    }
}
