public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreCustomer: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var defaultBillingAddressId: String
        public var defaultShippingAddressId: String
        public var companyName: String
        public var firstName: String
        public var lastName: String
        public var addresses: [Medusa.StoreCustomerAddress]
        public var phone: String?
        public var metadata: JSON?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            email: Coder::Coder.Text<Email::Email.Address>,
            defaultBillingAddressId: String,
            defaultShippingAddressId: String,
            companyName: String,
            firstName: String,
            lastName: String,
            addresses: [Medusa.StoreCustomerAddress],
            phone: String? = nil,
            metadata: JSON? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.email = email
            self.defaultBillingAddressId = defaultBillingAddressId
            self.defaultShippingAddressId = defaultShippingAddressId
            self.companyName = companyName
            self.firstName = firstName
            self.lastName = lastName
            self.addresses = addresses
            self.phone = phone
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
        }
    }
}
