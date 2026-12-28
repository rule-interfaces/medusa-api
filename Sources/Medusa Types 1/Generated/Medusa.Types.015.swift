public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminCustomerAddressResponse: Hashable, Sendable, JSON.Coded {
        public var address: Medusa.AdminCustomerAddress

        public init(address: Medusa.AdminCustomerAddress) {
            self.address = address
        }
    }
}
