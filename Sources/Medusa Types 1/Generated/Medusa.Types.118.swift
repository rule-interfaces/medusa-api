public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminUpdateStoreSupportedLocale: Hashable, Sendable, JSON.Coded {
        public var localeCode: String

        public init(localeCode: String) {
            self.localeCode = localeCode
        }
    }
}
