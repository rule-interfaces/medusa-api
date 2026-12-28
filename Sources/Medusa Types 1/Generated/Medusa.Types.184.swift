public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BaseCalculatedPriceSet: Hashable, Sendable, JSON.Coded {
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
        public var calculatedPrice: JSON?
        public var originalPrice: JSON?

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
            calculatedPrice: JSON? = nil,
            originalPrice: JSON? = nil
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
