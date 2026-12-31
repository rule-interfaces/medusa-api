public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminStockLocationResponse: Hashable, Sendable, JSON.Coded {
        public var stockLocation: Medusa.AdminStockLocation

        public init(stockLocation: Medusa.AdminStockLocation) {
            self.stockLocation = stockLocation
        }
    }
}
