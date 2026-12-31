public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminNotification: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var to: String
        public var channel: String
        public var template: String
        public var providerId: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var data: JSON?
        public var triggerType: String?
        public var resourceId: String?
        public var resourceType: String?
        public var receiverId: String?
        public var originalNotificationId: String?
        public var externalId: String?

        public init(
            id: String,
            to: String,
            channel: String,
            template: String,
            providerId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            data: JSON? = nil,
            triggerType: String? = nil,
            resourceId: String? = nil,
            resourceType: String? = nil,
            receiverId: String? = nil,
            originalNotificationId: String? = nil,
            externalId: String? = nil
        ) {
            self.id = id
            self.to = to
            self.channel = channel
            self.template = template
            self.providerId = providerId
            self.createdAt = createdAt
            self.data = data
            self.triggerType = triggerType
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.receiverId = receiverId
            self.originalNotificationId = originalNotificationId
            self.externalId = externalId
        }
    }
}
