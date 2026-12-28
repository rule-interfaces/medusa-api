public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminPluginsListResponse: Hashable, Sendable, JSON.Coded {
        public var plugins: [Medusa.AdminPlugin]

        public init(plugins: [Medusa.AdminPlugin]) {
            self.plugins = plugins
        }
    }
}
