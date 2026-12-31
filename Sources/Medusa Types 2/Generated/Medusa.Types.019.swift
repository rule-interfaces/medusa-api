public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminFulfillmentResponse: Hashable, Sendable, JSON.Coded {
        public var fulfillment: Medusa.AdminFulfillment

        public init(fulfillment: Medusa.AdminFulfillment) {
            self.fulfillment = fulfillment
        }
    }
}
