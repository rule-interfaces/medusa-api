public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BaseOrderShippingDetail: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var shippingMethodId: String
        public var shippingMethod: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var claimId: String?
        public var exchangeId: String?
        public var returnId: String?

        public init(
            id: String,
            shippingMethodId: String,
            shippingMethod: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            claimId: String? = nil,
            exchangeId: String? = nil,
            returnId: String? = nil
        ) {
            self.id = id
            self.shippingMethodId = shippingMethodId
            self.shippingMethod = shippingMethod
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.claimId = claimId
            self.exchangeId = exchangeId
            self.returnId = returnId
        }
    }
}
