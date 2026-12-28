public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StorePaymentCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var paymentCollection: Medusa.StorePaymentCollection

        public init(paymentCollection: Medusa.StorePaymentCollection) {
            self.paymentCollection = paymentCollection
        }
    }
}
