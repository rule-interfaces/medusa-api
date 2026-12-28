import Coder_Macros
public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminStockLocationAddress: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("address_1")
        public var address1: String
        @Named("address_2")
        public var address2: String
        public var company: String
        public var countryCode: String
        public var city: String
        public var phone: String
        public var postalCode: String
        public var province: String
        public var metadata: JSON

        public init(id: String, address1: String, address2: String, company: String, countryCode: String, city: String, phone: String, postalCode: String, province: String, metadata: JSON) {
            self.id = id
            self.address1 = address1
            self.address2 = address2
            self.company = company
            self.countryCode = countryCode
            self.city = city
            self.phone = phone
            self.postalCode = postalCode
            self.province = province
            self.metadata = metadata
        }
    }
}
