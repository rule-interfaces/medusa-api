public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminLocaleResponse: Hashable, Sendable, JSON.Coded {
        public var locale: Medusa.AdminLocale

        public init(locale: Medusa.AdminLocale) {
            self.locale = locale
        }
    }
}

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminModulesListResponse: Hashable, Sendable, JSON.Coded {
        public var modules: [Medusa.AdminModule]

        public init(modules: [Medusa.AdminModule]) {
            self.modules = modules
        }
    }
}
