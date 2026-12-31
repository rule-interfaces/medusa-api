public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreCalculatedPrice: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var calculatedAmount: Double
        public var originalAmount: Double
        public var currencyCode: String
        public var originalAmountWithTax: Double
        public var originalAmountWithoutTax: Double
        public var isCalculatedPricePriceList: Bool?
        public var isCalculatedPriceTaxInclusive: Bool?
        public var calculatedAmountWithTax: Double?
        public var calculatedAmountWithoutTax: Double?
        public var isOriginalPricePriceList: Bool?
        public var isOriginalPriceTaxInclusive: Bool?
        public var calculatedPrice: Medusa.StoreCalculatedPrice.CalculatedPrice?
        public var originalPrice: Medusa.StoreCalculatedPrice.OriginalPrice?

        public init(
            id: String,
            calculatedAmount: Double,
            originalAmount: Double,
            currencyCode: String,
            originalAmountWithTax: Double,
            originalAmountWithoutTax: Double,
            isCalculatedPricePriceList: Bool? = nil,
            isCalculatedPriceTaxInclusive: Bool? = nil,
            calculatedAmountWithTax: Double? = nil,
            calculatedAmountWithoutTax: Double? = nil,
            isOriginalPricePriceList: Bool? = nil,
            isOriginalPriceTaxInclusive: Bool? = nil,
            calculatedPrice: Medusa.StoreCalculatedPrice.CalculatedPrice? = nil,
            originalPrice: Medusa.StoreCalculatedPrice.OriginalPrice? = nil
        ) {
            self.id = id
            self.calculatedAmount = calculatedAmount
            self.originalAmount = originalAmount
            self.currencyCode = currencyCode
            self.originalAmountWithTax = originalAmountWithTax
            self.originalAmountWithoutTax = originalAmountWithoutTax
            self.isCalculatedPricePriceList = isCalculatedPricePriceList
            self.isCalculatedPriceTaxInclusive = isCalculatedPriceTaxInclusive
            self.calculatedAmountWithTax = calculatedAmountWithTax
            self.calculatedAmountWithoutTax = calculatedAmountWithoutTax
            self.isOriginalPricePriceList = isOriginalPricePriceList
            self.isOriginalPriceTaxInclusive = isOriginalPriceTaxInclusive
            self.calculatedPrice = calculatedPrice
            self.originalPrice = originalPrice
        }
    }
}

extension Medusa.StoreCalculatedPrice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CalculatedPrice: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var priceListId: String
        public var priceListType: String
        public var minQuantity: Double
        public var maxQuantity: Double

        public init(id: String, priceListId: String, priceListType: String, minQuantity: Double, maxQuantity: Double) {
            self.id = id
            self.priceListId = priceListId
            self.priceListType = priceListType
            self.minQuantity = minQuantity
            self.maxQuantity = maxQuantity
        }
    }
}

extension Medusa.StoreCalculatedPrice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OriginalPrice: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var priceListId: String
        public var priceListType: String
        public var minQuantity: Double
        public var maxQuantity: Double

        public init(id: String, priceListId: String, priceListType: String, minQuantity: Double, maxQuantity: Double) {
            self.id = id
            self.priceListId = priceListId
            self.priceListType = priceListType
            self.minQuantity = minQuantity
            self.maxQuantity = maxQuantity
        }
    }
}
