public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreCurrencyResponse: Hashable, Sendable, JSON.Coded {
        public var currency: Medusa.StoreCurrency

        public init(currency: Medusa.StoreCurrency) {
            self.currency = currency
        }
    }
}
