public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminPromotionResponse: Hashable, Sendable, JSON.Coded {
        public var promotion: Medusa.AdminPromotion

        @inline(never)
        public init(promotion: Medusa.AdminPromotion) {
            self.promotion = promotion
        }
    }
}

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefundReasonResponse: Hashable, Sendable, JSON.Coded {
        public var refundReason: Medusa.AdminRefundReason

        public init(refundReason: Medusa.AdminRefundReason) {
            self.refundReason = refundReason
        }
    }
}
