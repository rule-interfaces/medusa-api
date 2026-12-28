public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminNotificationListResponse: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var notifications: [Medusa.AdminNotification]
        public var estimateCount: Double?

        public init(limit: Double, offset: Double, count: Double, notifications: [Medusa.AdminNotification], estimateCount: Double? = nil) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.notifications = notifications
            self.estimateCount = estimateCount
        }
    }
}
