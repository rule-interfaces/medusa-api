public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminRetryFailedEventsPreviewResponse: Hashable, Sendable, JSON.Coded {
        public var count: Double
        public var retryableCount: Double
        public var missingSubscriberIds: [String]
        public var droppedSubscriberIds: [String]
        public var unverifiedCount: Double

        public init(count: Double, retryableCount: Double, missingSubscriberIds: [String], droppedSubscriberIds: [String], unverifiedCount: Double) {
            self.count = count
            self.retryableCount = retryableCount
            self.missingSubscriberIds = missingSubscriberIds
            self.droppedSubscriberIds = droppedSubscriberIds
            self.unverifiedCount = unverifiedCount
        }
    }
}
