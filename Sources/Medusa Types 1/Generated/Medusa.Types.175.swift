public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BaseOrderSummary: Hashable, Sendable, JSON.Coded {
        public var paidTotal: Double
        public var refundedTotal: Double
        public var pendingDifference: Double
        public var currentOrderTotal: Double
        public var originalOrderTotal: Double
        public var transactionTotal: Double
        public var accountingTotal: Double

        public init(paidTotal: Double, refundedTotal: Double, pendingDifference: Double, currentOrderTotal: Double, originalOrderTotal: Double, transactionTotal: Double, accountingTotal: Double) {
            self.paidTotal = paidTotal
            self.refundedTotal = refundedTotal
            self.pendingDifference = pendingDifference
            self.currentOrderTotal = currentOrderTotal
            self.originalOrderTotal = originalOrderTotal
            self.transactionTotal = transactionTotal
            self.accountingTotal = accountingTotal
        }
    }
}
