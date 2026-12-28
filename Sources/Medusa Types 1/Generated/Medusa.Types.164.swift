public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminFulfillment: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var locationId: String
        public var providerId: String
        public var shippingOptionId: String
        public var provider: Medusa.AdminFulfillmentProvider
        public var deliveryAddress: Medusa.AdminFulfillmentAddress
        public var items: [Medusa.AdminFulfillmentItem]
        public var labels: [Medusa.AdminFulfillmentLabel]
        public var packedAt: String
        public var shippedAt: String
        public var deliveredAt: String
        public var canceledAt: String
        public var data: JSON
        public var metadata: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: String,
            locationId: String,
            providerId: String,
            shippingOptionId: String,
            provider: Medusa.AdminFulfillmentProvider,
            deliveryAddress: Medusa.AdminFulfillmentAddress,
            items: [Medusa.AdminFulfillmentItem],
            labels: [Medusa.AdminFulfillmentLabel],
            packedAt: String,
            shippedAt: String,
            deliveredAt: String,
            canceledAt: String,
            data: JSON,
            metadata: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.locationId = locationId
            self.providerId = providerId
            self.shippingOptionId = shippingOptionId
            self.provider = provider
            self.deliveryAddress = deliveryAddress
            self.items = items
            self.labels = labels
            self.packedAt = packedAt
            self.shippedAt = shippedAt
            self.deliveredAt = deliveredAt
            self.canceledAt = canceledAt
            self.data = data
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
        }
    }
}
