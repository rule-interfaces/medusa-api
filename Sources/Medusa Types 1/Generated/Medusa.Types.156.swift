public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminFailedEventError: Hashable, Sendable, JSON.Coded {
        public var stack: String
        public var subscriberId: String
        public var message: String

        public init(stack: String, subscriberId: String, message: String) {
            self.stack = stack
            self.subscriberId = subscriberId
            self.message = message
        }
    }
}
