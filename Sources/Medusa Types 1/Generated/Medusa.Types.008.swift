public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminCurrencyResponse: Hashable, Sendable, JSON.Coded {
        public var currency: Medusa.AdminCurrency

        public init(currency: Medusa.AdminCurrency) {
            self.currency = currency
        }
    }
}
