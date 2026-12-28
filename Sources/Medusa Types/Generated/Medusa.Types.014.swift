public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminExchangeRequestResponse: Hashable, Sendable, JSON.Coded {
        public var `return`: Medusa.AdminReturn
        public var orderPreview: Medusa.AdminOrderPreview
        public var exchange: Medusa.AdminExchange

        @inline(never)
        public init(return: Medusa.AdminReturn, orderPreview: Medusa.AdminOrderPreview, exchange: Medusa.AdminExchange) {
            self.`return` = `return`
            self.orderPreview = orderPreview
            self.exchange = exchange
        }
    }
}
