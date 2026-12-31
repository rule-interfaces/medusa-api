public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminPayment: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var amount: Double
        public var currencyCode: String
        public var providerId: String
        public var authorizedAmount: Double?
        public var data: JSON?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var capturedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var capturedAmount: Double?
        public var refundedAmount: Double?
        public var captures: [Medusa.BaseCapture]?
        public var refunds: [Medusa.AdminRefund]?
        public var paymentCollection: JSON?
        public var paymentSession: Medusa.AdminPaymentSession?

        public init(
            id: String,
            amount: Double,
            currencyCode: String,
            providerId: String,
            authorizedAmount: Double? = nil,
            data: JSON? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            capturedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            capturedAmount: Double? = nil,
            refundedAmount: Double? = nil,
            captures: [Medusa.BaseCapture]? = nil,
            refunds: [Medusa.AdminRefund]? = nil,
            paymentCollection: JSON? = nil,
            paymentSession: Medusa.AdminPaymentSession? = nil
        ) {
            self.id = id
            self.amount = amount
            self.currencyCode = currencyCode
            self.providerId = providerId
            self.authorizedAmount = authorizedAmount
            self.data = data
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.capturedAt = capturedAt
            self.canceledAt = canceledAt
            self.capturedAmount = capturedAmount
            self.refundedAmount = refundedAmount
            self.captures = captures
            self.refunds = refunds
            self.paymentCollection = paymentCollection
            self.paymentSession = paymentSession
        }
    }
}
