public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminExchangeOrderResponse: Hashable, Sendable, JSON.Coded {
        public var order: Medusa.Order
        public var exchange: Medusa.AdminExchange

        @inline(never)
        public init(order: Medusa.Order, exchange: Medusa.AdminExchange) {
            self.order = order
            self.exchange = exchange
        }
    }
}

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminExchangeResponse: Hashable, Sendable, JSON.Coded {
        public var exchange: Medusa.AdminExchange

        @inline(never)
        public init(exchange: Medusa.AdminExchange) {
            self.exchange = exchange
        }
    }
}
