public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminEventSubscriberListResponse: Hashable, Sendable, JSON.Coded {
        public var subscribers: [Medusa.AdminEventSubscriber]
        public var count: Double

        public init(subscribers: [Medusa.AdminEventSubscriber], count: Double) {
            self.subscribers = subscribers
            self.count = count
        }
    }
}
