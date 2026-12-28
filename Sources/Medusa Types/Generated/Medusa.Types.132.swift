public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminRefund: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var amount: Double
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var payment: Medusa.BasePayment
        public var refundReasonId: String?
        public var note: String?
        public var createdBy: String?
        public var refundReason: Medusa.BaseRefundReason?
        public var idempotencyKey: String?

        public init(
            id: String,
            amount: Double,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            payment: Medusa.BasePayment,
            refundReasonId: String? = nil,
            note: String? = nil,
            createdBy: String? = nil,
            refundReason: Medusa.BaseRefundReason? = nil,
            idempotencyKey: String? = nil
        ) {
            self.id = id
            self.amount = amount
            self.createdAt = createdAt
            self.payment = payment
            self.refundReasonId = refundReasonId
            self.note = note
            self.createdBy = createdBy
            self.refundReason = refundReason
            self.idempotencyKey = idempotencyKey
        }
    }
}
