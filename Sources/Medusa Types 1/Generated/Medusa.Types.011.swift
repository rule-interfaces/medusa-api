public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminCustomerGroupResponse: Hashable, Sendable, JSON.Coded {
        public var customerGroup: Medusa.AdminCustomerGroup

        public init(customerGroup: Medusa.AdminCustomerGroup) {
            self.customerGroup = customerGroup
        }
    }
}
