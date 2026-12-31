public import JSON
public import JSON_Macros
public import Medusa_Types_1
public import Medusa_Types_2

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreCartResponse: Hashable, Sendable, JSON.Coded {
        public var cart: Medusa.StoreCart

        @inline(never)
        public init(cart: Medusa.StoreCart) {
            self.cart = cart
        }
    }
}
