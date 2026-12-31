public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminExchangePreviewResponse: Hashable, Sendable, JSON.Coded {
        public var orderPreview: Medusa.AdminOrderPreview
        public var exchange: Medusa.AdminExchange

        @inline(never)
        public init(orderPreview: Medusa.AdminOrderPreview, exchange: Medusa.AdminExchange) {
            self.orderPreview = orderPreview
            self.exchange = exchange
        }
    }
}
