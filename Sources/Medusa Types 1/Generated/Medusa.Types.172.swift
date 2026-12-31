public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminOrderFulfillment: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var locationId: String
        public var packedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var shippedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deliveredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var data: JSON
        public var providerId: String
        public var shippingOptionId: String
        public var metadata: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var requiresShipping: Bool
        public var createdBy: String
        public var markedShippedBy: String

        public init(
            id: String,
            locationId: String,
            packedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            shippedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deliveredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            data: JSON,
            providerId: String,
            shippingOptionId: String,
            metadata: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            requiresShipping: Bool,
            createdBy: String,
            markedShippedBy: String
        ) {
            self.id = id
            self.locationId = locationId
            self.packedAt = packedAt
            self.shippedAt = shippedAt
            self.deliveredAt = deliveredAt
            self.canceledAt = canceledAt
            self.data = data
            self.providerId = providerId
            self.shippingOptionId = shippingOptionId
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.requiresShipping = requiresShipping
            self.createdBy = createdBy
            self.markedShippedBy = markedShippedBy
        }
    }
}
