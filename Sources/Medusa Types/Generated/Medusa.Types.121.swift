public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminDeliveredEventDetail: Hashable, Sendable, JSON.Coded {
        public var subscribers: [Medusa.AdminDeliveredEventSubscriber]
        public var data: JSON
        public var errors: [Medusa.AdminFailedEventError]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deliveredAt: String
        public var expiresAt: String
        public var id: String
        public var name: String
        public var failedAttempts: Double
        public var maxAttempts: Double
        public var orderingKey: String
        public var completedSubscriberIds: [String]

        public init(
            subscribers: [Medusa.AdminDeliveredEventSubscriber],
            data: JSON,
            errors: [Medusa.AdminFailedEventError],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deliveredAt: String,
            expiresAt: String,
            id: String,
            name: String,
            failedAttempts: Double,
            maxAttempts: Double,
            orderingKey: String,
            completedSubscriberIds: [String]
        ) {
            self.subscribers = subscribers
            self.data = data
            self.errors = errors
            self.createdAt = createdAt
            self.deliveredAt = deliveredAt
            self.expiresAt = expiresAt
            self.id = id
            self.name = name
            self.failedAttempts = failedAttempts
            self.maxAttempts = maxAttempts
            self.orderingKey = orderingKey
            self.completedSubscriberIds = completedSubscriberIds
        }
    }
}
