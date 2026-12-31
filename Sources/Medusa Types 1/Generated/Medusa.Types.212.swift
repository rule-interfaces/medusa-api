public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreCustomerAddress: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var addressName: String
        public var isDefaultShipping: Bool
        public var isDefaultBilling: Bool
        public var customerId: String
        public var company: String
        public var firstName: String
        public var lastName: String
        @Named("address_1")
        public var address1: String
        @Named("address_2")
        public var address2: String
        public var city: String
        public var countryCode: String
        public var province: String
        public var postalCode: String
        public var phone: String
        public var metadata: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: String,
            addressName: String,
            isDefaultShipping: Bool,
            isDefaultBilling: Bool,
            customerId: String,
            company: String,
            firstName: String,
            lastName: String,
            address1: String,
            address2: String,
            city: String,
            countryCode: String,
            province: String,
            postalCode: String,
            phone: String,
            metadata: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.addressName = addressName
            self.isDefaultShipping = isDefaultShipping
            self.isDefaultBilling = isDefaultBilling
            self.customerId = customerId
            self.company = company
            self.firstName = firstName
            self.lastName = lastName
            self.address1 = address1
            self.address2 = address2
            self.city = city
            self.countryCode = countryCode
            self.province = province
            self.postalCode = postalCode
            self.phone = phone
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
