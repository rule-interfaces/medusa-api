public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminRegion: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var currencyCode: String
        public var automaticTaxes: Bool?
        public var countries: [Medusa.AdminRegionCountry]?
        public var paymentProviders: [Medusa.AdminPaymentProvider]?
        public var metadata: JSON?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            name: String,
            currencyCode: String,
            automaticTaxes: Bool? = nil,
            countries: [Medusa.AdminRegionCountry]? = nil,
            paymentProviders: [Medusa.AdminPaymentProvider]? = nil,
            metadata: JSON? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.name = name
            self.currencyCode = currencyCode
            self.automaticTaxes = automaticTaxes
            self.countries = countries
            self.paymentProviders = paymentProviders
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
