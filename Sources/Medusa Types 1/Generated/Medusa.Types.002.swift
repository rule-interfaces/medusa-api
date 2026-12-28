public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminApiKeyResponse: Hashable, Sendable, JSON.Coded {
        public var apiKey: Medusa.AdminApiKey

        public init(apiKey: Medusa.AdminApiKey) {
            self.apiKey = apiKey
        }
    }
}
