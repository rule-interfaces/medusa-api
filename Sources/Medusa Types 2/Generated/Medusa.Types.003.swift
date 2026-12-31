public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminClaimRequestResponse: Hashable, Sendable, JSON.Coded {
        public var `return`: Medusa.AdminReturn
        public var orderPreview: Medusa.AdminOrderPreview
        public var claim: Medusa.Indirect<Medusa.AdminClaim>

        @inline(never)
        public init(return: Medusa.AdminReturn, orderPreview: Medusa.AdminOrderPreview, claim: Medusa.Indirect<Medusa.AdminClaim>) {
            self.`return` = `return`
            self.orderPreview = orderPreview
            self.claim = claim
        }
    }
}
