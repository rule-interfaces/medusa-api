public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreLocaleListResponse: Hashable, Sendable, JSON.Coded {
        public var locales: [Medusa.StoreLocale]

        public init(locales: [Medusa.StoreLocale]) {
            self.locales = locales
        }
    }
}

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreOrderResponse: Hashable, Sendable, JSON.Coded {
        public var order: Medusa.StoreOrder

        @inline(never)
        public init(order: Medusa.StoreOrder) {
            self.order = order
        }
    }
}
