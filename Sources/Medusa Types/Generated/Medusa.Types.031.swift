public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminPaymentResponse: Hashable, Sendable, JSON.Coded {
        public var payment: Medusa.AdminPayment

        public init(payment: Medusa.AdminPayment) {
            self.payment = payment
        }
    }
}
