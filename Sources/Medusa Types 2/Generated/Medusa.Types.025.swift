public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminOrderChangesResponse: Hashable, Sendable, JSON.Coded {
        public var orderChanges: [Medusa.AdminOrderChange]

        public init(orderChanges: [Medusa.AdminOrderChange]) {
            self.orderChanges = orderChanges
        }
    }
}
