public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminOrderItem: Hashable, Sendable, JSON.Coded {
        public var orderId: String
        public var itemId: String
        public var version: Double
        public var history: Medusa.AdminOrderItem.History
        public var item: Medusa.AdminOrderLineItem

        @inline(never)
        public init(orderId: String, itemId: String, version: Double, history: Medusa.AdminOrderItem.History, item: Medusa.AdminOrderLineItem) {
            self.orderId = orderId
            self.itemId = itemId
            self.version = version
            self.history = history
            self.item = item
        }
    }
}

extension Medusa.AdminOrderItem.History {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Version: Hashable, Sendable, JSON.Coded {
        public var from: Double
        public var to: Double

        public init(from: Double, to: Double) {
            self.from = from
            self.to = to
        }
    }
}

extension Medusa.AdminOrderItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct History: Hashable, Sendable, JSON.Coded {
        public var version: Medusa.AdminOrderItem.History.Version

        public init(version: Medusa.AdminOrderItem.History.Version) {
            self.version = version
        }
    }
}
