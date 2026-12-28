public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminPricePreferenceResponse: Hashable, Sendable, JSON.Coded {
        public var pricePreference: Medusa.AdminPricePreference

        public init(pricePreference: Medusa.AdminPricePreference) {
            self.pricePreference = pricePreference
        }
    }
}
