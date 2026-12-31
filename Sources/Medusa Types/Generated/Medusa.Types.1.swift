public import JSON
public import JSON_Macros
public import Medusa_Types_1
public import Medusa_Types_2

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminReturnPreviewResponse: Hashable, Sendable, JSON.Coded {
        public var orderPreview: Medusa.AdminOrderPreview
        public var `return`: Medusa.AdminReturn

        @inline(never)
        public init(orderPreview: Medusa.AdminOrderPreview, return: Medusa.AdminReturn) {
            self.orderPreview = orderPreview
            self.`return` = `return`
        }
    }
}
