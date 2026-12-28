public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthCallbackResponse: Hashable, Sendable, JSON.Coded {
        public var location: String

        public init(location: String) {
            self.location = location
        }
    }
}
