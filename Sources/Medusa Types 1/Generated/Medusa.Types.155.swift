public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminFailedEventPayload: Hashable, Sendable, JSON.Coded {
        public var data: JSON
        public var metadata: JSON

        public init(data: JSON, metadata: JSON) {
            self.data = data
            self.metadata = metadata
        }
    }
}
