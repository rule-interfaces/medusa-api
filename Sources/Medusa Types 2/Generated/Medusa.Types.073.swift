public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminStoreResponse: Hashable, Sendable, JSON.Coded {
        public var store: Medusa.AdminStore

        public init(store: Medusa.AdminStore) {
            self.store = store
        }
    }
}

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminTaxRateResponse: Hashable, Sendable, JSON.Coded {
        public var taxRate: Medusa.AdminTaxRate

        public init(taxRate: Medusa.AdminTaxRate) {
            self.taxRate = taxRate
        }
    }
}
