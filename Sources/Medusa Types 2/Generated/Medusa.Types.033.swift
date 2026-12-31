public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminPriceListResponse: Hashable, Sendable, JSON.Coded {
        public var priceList: Medusa.AdminPriceList

        public init(priceList: Medusa.AdminPriceList) {
            self.priceList = priceList
        }
    }
}

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminProductOptionValueResponse: Hashable, Sendable, JSON.Coded {
        public var productOptionValue: Medusa.AdminProductOptionValue

        public init(productOptionValue: Medusa.AdminProductOptionValue) {
            self.productOptionValue = productOptionValue
        }
    }
}
