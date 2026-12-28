public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminDeliveredEventResponse: Hashable, Sendable, JSON.Coded {
        public var event: Medusa.AdminDeliveredEventDetail

        public init(event: Medusa.AdminDeliveredEventDetail) {
            self.event = event
        }
    }
}

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminFailedEventResponse: Hashable, Sendable, JSON.Coded {
        public var event: Medusa.AdminFailedEventDetail

        public init(event: Medusa.AdminFailedEventDetail) {
            self.event = event
        }
    }
}
