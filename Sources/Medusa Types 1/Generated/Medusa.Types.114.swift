import Coder_Macros
public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminUpsertStockLocationAddress: Hashable, Sendable, JSON.Coded {
        @Named("address_1")
        public var address1: String
        public var countryCode: String
        @Named("address_2")
        public var address2: String?
        public var company: String?
        public var city: String?
        public var phone: String?
        public var postalCode: String?
        public var province: String?
        public var metadata: JSON?

        public init(
            address1: String,
            countryCode: String,
            address2: String? = nil,
            company: String? = nil,
            city: String? = nil,
            phone: String? = nil,
            postalCode: String? = nil,
            province: String? = nil,
            metadata: JSON? = nil
        ) {
            self.address1 = address1
            self.countryCode = countryCode
            self.address2 = address2
            self.company = company
            self.city = city
            self.phone = phone
            self.postalCode = postalCode
            self.province = province
            self.metadata = metadata
        }
    }
}
