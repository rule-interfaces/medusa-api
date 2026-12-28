public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminRetryFailedEventsResponse: Hashable, Sendable, JSON.Coded {
        public var retriedCount: Double
        public var skippedCount: Double
        public var error: String

        public init(retriedCount: Double, skippedCount: Double, error: String) {
            self.retriedCount = retriedCount
            self.skippedCount = skippedCount
            self.error = error
        }
    }
}
