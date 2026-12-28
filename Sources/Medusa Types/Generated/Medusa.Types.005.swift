public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminClaimOrderResponse: Hashable, Sendable, JSON.Coded {
        public var order: Medusa.Order
        public var claim: Medusa.Indirect<Medusa.AdminClaim>

        @inline(never)
        public init(order: Medusa.Order, claim: Medusa.Indirect<Medusa.AdminClaim>) {
            self.order = order
            self.claim = claim
        }
    }
}

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminClaimResponse: Hashable, Sendable, JSON.Coded {
        public var claim: Medusa.Indirect<Medusa.AdminClaim>

        public init(claim: Medusa.Indirect<Medusa.AdminClaim>) {
            self.claim = claim
        }
    }
}
