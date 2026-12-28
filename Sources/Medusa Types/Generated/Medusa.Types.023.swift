public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminInviteResponse: Hashable, Sendable, JSON.Coded {
        public var invite: Medusa.AdminInvite

        public init(invite: Medusa.AdminInvite) {
            self.invite = invite
        }
    }
}

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminOrderChangeResponse: Hashable, Sendable, JSON.Coded {
        public var orderChange: Medusa.Indirect<Medusa.AdminOrderChange>

        public init(orderChange: Medusa.Indirect<Medusa.AdminOrderChange>) {
            self.orderChange = orderChange
        }
    }
}
