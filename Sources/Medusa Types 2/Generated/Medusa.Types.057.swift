public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminReturnReasonResponse: Hashable, Sendable, JSON.Coded {
        public var returnReason: Medusa.AdminReturnReason

        public init(returnReason: Medusa.AdminReturnReason) {
            self.returnReason = returnReason
        }
    }
}

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminOrderReturnResponse: Hashable, Sendable, JSON.Coded {
        public var order: Medusa.Order
        public var `return`: Medusa.AdminReturn

        @inline(never)
        public init(order: Medusa.Order, return: Medusa.AdminReturn) {
            self.order = order
            self.`return` = `return`
        }
    }
}
