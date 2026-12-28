public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminEventSummaryResponse: Hashable, Sendable, JSON.Coded {
        public var summary: Medusa.AdminEventQueueSummary

        public init(summary: Medusa.AdminEventQueueSummary) {
            self.summary = summary
        }
    }
}
