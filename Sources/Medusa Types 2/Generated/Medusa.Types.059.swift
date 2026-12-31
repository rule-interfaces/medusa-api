public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminReturnResponse: Hashable, Sendable, JSON.Coded {
        public var `return`: Medusa.AdminReturn

        public init(return: Medusa.AdminReturn) {
            self.`return` = `return`
        }
    }
}

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminSalesChannelResponse: Hashable, Sendable, JSON.Coded {
        public var salesChannel: Medusa.AdminSalesChannel

        public init(salesChannel: Medusa.AdminSalesChannel) {
            self.salesChannel = salesChannel
        }
    }
}
