public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var collection: Medusa.AdminCollection

        public init(collection: Medusa.AdminCollection) {
            self.collection = collection
        }
    }
}

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminCustomerResponse: Hashable, Sendable, JSON.Coded {
        public var customer: Medusa.AdminCustomer

        public init(customer: Medusa.AdminCustomer) {
            self.customer = customer
        }
    }
}
