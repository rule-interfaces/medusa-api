public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminNotificationResponse: Hashable, Sendable, JSON.Coded {
        public var notification: Medusa.AdminNotification

        public init(notification: Medusa.AdminNotification) {
            self.notification = notification
        }
    }
}

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminExportOrderResponse: Hashable, Sendable, JSON.Coded {
        public var transactionId: String

        public init(transactionId: String) {
            self.transactionId = transactionId
        }
    }
}
