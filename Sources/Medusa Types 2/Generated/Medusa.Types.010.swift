public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminDraftOrderResponse: Hashable, Sendable, JSON.Coded {
        public var draftOrder: Medusa.AdminDraftOrder

        @inline(never)
        public init(draftOrder: Medusa.AdminDraftOrder) {
            self.draftOrder = draftOrder
        }
    }
}

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminOrderResponse: Hashable, Sendable, JSON.Coded {
        public var order: Medusa.AdminOrder

        @inline(never)
        public init(order: Medusa.AdminOrder) {
            self.order = order
        }
    }
}
