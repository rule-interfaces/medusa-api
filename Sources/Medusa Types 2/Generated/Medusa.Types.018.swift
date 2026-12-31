public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminServiceZoneDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool
        public var parent: Medusa.AdminFulfillmentSet?

        public init(id: String, object: String, deleted: Bool, parent: Medusa.AdminFulfillmentSet? = nil) {
            self.id = id
            self.object = object
            self.deleted = deleted
            self.parent = parent
        }
    }
}
