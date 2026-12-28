public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminFailedEventDetail: Hashable, Sendable, JSON.Coded {
        public var subscribers: [Medusa.AdminFailedEventSubscriber]
        public var data: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var failedAt: String
        public var expiresAt: String
        public var id: String
        public var name: String
        public var attempts: Double
        public var maxAttempts: Double
        public var orderingKey: String
        public var completedSubscriberIds: [String]
        public var errors: [Medusa.AdminFailedEventDetail.Errors]
        public var lastError: String
        public var missingSubscriberIds: [String]
        public var canRetry: Bool

        public init(
            subscribers: [Medusa.AdminFailedEventSubscriber],
            data: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            failedAt: String,
            expiresAt: String,
            id: String,
            name: String,
            attempts: Double,
            maxAttempts: Double,
            orderingKey: String,
            completedSubscriberIds: [String],
            errors: [Medusa.AdminFailedEventDetail.Errors],
            lastError: String,
            missingSubscriberIds: [String],
            canRetry: Bool
        ) {
            self.subscribers = subscribers
            self.data = data
            self.createdAt = createdAt
            self.failedAt = failedAt
            self.expiresAt = expiresAt
            self.id = id
            self.name = name
            self.attempts = attempts
            self.maxAttempts = maxAttempts
            self.orderingKey = orderingKey
            self.completedSubscriberIds = completedSubscriberIds
            self.errors = errors
            self.lastError = lastError
            self.missingSubscriberIds = missingSubscriberIds
            self.canRetry = canRetry
        }
    }
}

extension Medusa.AdminFailedEventDetail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var subscriberId: String
        public var message: String
        public var stack: String

        public init(subscriberId: String, message: String, stack: String) {
            self.subscriberId = subscriberId
            self.message = message
            self.stack = stack
        }
    }
}
