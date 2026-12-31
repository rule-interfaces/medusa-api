public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminUserAuthProvidersResponse: Hashable, Sendable, JSON.Coded {
        public var providers: [String]

        public init(providers: [String]) {
            self.providers = providers
        }
    }
}
