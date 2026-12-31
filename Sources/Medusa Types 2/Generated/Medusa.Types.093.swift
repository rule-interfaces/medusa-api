public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreCustomerResponse: Hashable, Sendable, JSON.Coded {
        public var customer: Medusa.StoreCustomer

        public init(customer: Medusa.StoreCustomer) {
            self.customer = customer
        }
    }
}

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreCustomerAddressResponse: Hashable, Sendable, JSON.Coded {
        public var address: Medusa.StoreCustomerAddress

        public init(address: Medusa.StoreCustomerAddress) {
            self.address = address
        }
    }
}
