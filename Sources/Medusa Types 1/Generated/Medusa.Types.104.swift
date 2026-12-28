public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminSearchIndexReindexResponse: Hashable, Sendable, JSON.Coded {
        public var jobId: String
        public var indexes: [String]

        public init(jobId: String, indexes: [String]) {
            self.jobId = jobId
            self.indexes = indexes
        }
    }
}
