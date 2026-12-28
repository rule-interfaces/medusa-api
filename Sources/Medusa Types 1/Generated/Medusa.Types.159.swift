public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminEventQueueSummary: Hashable, Sendable, JSON.Coded {
        public var states: Medusa.AdminEventQueueSummary.States
        public var oldestReadyMs: Double
        public var failed: Double
        public var failedEventNames: [String]
        public var deliveredRetentionMinutes: Double

        public init(states: Medusa.AdminEventQueueSummary.States, oldestReadyMs: Double, failed: Double, failedEventNames: [String], deliveredRetentionMinutes: Double) {
            self.states = states
            self.oldestReadyMs = oldestReadyMs
            self.failed = failed
            self.failedEventNames = failedEventNames
            self.deliveredRetentionMinutes = deliveredRetentionMinutes
        }
    }
}

extension Medusa.AdminEventQueueSummary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct States: Hashable, Sendable, JSON.Coded {
        public var ready: Double
        public var delivering: Double
        public var retrying: Double
        public var scheduled: Double
        public var blocked: Double
        public var held: Double

        public init(ready: Double, delivering: Double, retrying: Double, scheduled: Double, blocked: Double, held: Double) {
            self.ready = ready
            self.delivering = delivering
            self.retrying = retrying
            self.scheduled = scheduled
            self.blocked = blocked
            self.held = held
        }
    }
}
