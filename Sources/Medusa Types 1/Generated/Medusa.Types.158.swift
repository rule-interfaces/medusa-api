public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminEventSubscriber: Hashable, Sendable, JSON.Coded {
        public var registered: Bool
        public var failedCount: Double
        public var id: String
        public var events: [String]
        public var source: String
        public var inProcess: Bool

        public init(registered: Bool, failedCount: Double, id: String, events: [String], source: String, inProcess: Bool) {
            self.registered = registered
            self.failedCount = failedCount
            self.id = id
            self.events = events
            self.source = source
            self.inProcess = inProcess
        }
    }
}
