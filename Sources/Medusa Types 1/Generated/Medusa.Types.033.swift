import Coder_Macros
public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminFulfillmentDeliveryAddress: Hashable, Sendable, JSON.Coded {
        public var firstName: String?
        public var lastName: String?
        public var phone: String?
        public var company: String?
        @Named("address_1")
        public var address1: String?
        @Named("address_2")
        public var address2: String?
        public var city: String?
        public var countryCode: String?
        public var province: String?
        public var postalCode: String?
        public var metadata: JSON?

        public init(
            firstName: String? = nil,
            lastName: String? = nil,
            phone: String? = nil,
            company: String? = nil,
            address1: String? = nil,
            address2: String? = nil,
            city: String? = nil,
            countryCode: String? = nil,
            province: String? = nil,
            postalCode: String? = nil,
            metadata: JSON? = nil
        ) {
            self.firstName = firstName
            self.lastName = lastName
            self.phone = phone
            self.company = company
            self.address1 = address1
            self.address2 = address2
            self.city = city
            self.countryCode = countryCode
            self.province = province
            self.postalCode = postalCode
            self.metadata = metadata
        }
    }
}
