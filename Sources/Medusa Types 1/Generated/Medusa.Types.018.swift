public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminDeliveredEventPayloadResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Medusa.AdminFailedEventPayload

        public init(payload: Medusa.AdminFailedEventPayload) {
            self.payload = payload
        }
    }
}
