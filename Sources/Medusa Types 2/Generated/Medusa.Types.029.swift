public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminPaymentCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var paymentCollection: Medusa.AdminPaymentCollection

        public init(paymentCollection: Medusa.AdminPaymentCollection) {
            self.paymentCollection = paymentCollection
        }
    }
}
