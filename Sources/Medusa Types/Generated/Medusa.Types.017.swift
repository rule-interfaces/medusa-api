public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminFulfillmentSetResponse: Hashable, Sendable, JSON.Coded {
        public var fulfillmentSet: Medusa.AdminFulfillmentSet

        public init(fulfillmentSet: Medusa.AdminFulfillmentSet) {
            self.fulfillmentSet = fulfillmentSet
        }
    }
}

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminServiceZoneResponse: Hashable, Sendable, JSON.Coded {
        public var serviceZone: Medusa.AdminServiceZone

        public init(serviceZone: Medusa.AdminServiceZone) {
            self.serviceZone = serviceZone
        }
    }
}
