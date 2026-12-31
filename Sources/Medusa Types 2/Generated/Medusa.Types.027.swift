public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminAuthorizeOrderPaymentSessionResponse: Hashable, Sendable, JSON.Coded {
        public var order: Medusa.AdminOrder
        public var isAuthorized: Bool

        @inline(never)
        public init(order: Medusa.AdminOrder, isAuthorized: Bool) {
            self.order = order
            self.isAuthorized = isAuthorized
        }
    }
}

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminOrderPreviewResponse: Hashable, Sendable, JSON.Coded {
        public var order: Medusa.AdminOrderPreview

        @inline(never)
        public init(order: Medusa.AdminOrderPreview) {
            self.order = order
        }
    }
}
