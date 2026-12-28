public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreOrderAddress: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var metadata: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var customerId: String?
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
        public var country: Medusa.StoreRegionCountry?
        public var province: String?
        public var postalCode: String?

        public init(
            id: String,
            metadata: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            customerId: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            phone: String? = nil,
            company: String? = nil,
            address1: String? = nil,
            address2: String? = nil,
            city: String? = nil,
            countryCode: String? = nil,
            country: Medusa.StoreRegionCountry? = nil,
            province: String? = nil,
            postalCode: String? = nil
        ) {
            self.id = id
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.customerId = customerId
            self.firstName = firstName
            self.lastName = lastName
            self.phone = phone
            self.company = company
            self.address1 = address1
            self.address2 = address2
            self.city = city
            self.countryCode = countryCode
            self.country = country
            self.province = province
            self.postalCode = postalCode
        }
    }
}
