public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminUserRoleListResponse: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var roles: [Medusa.AdminRbacRole]
        public var estimateCount: Double?

        public init(limit: Double, offset: Double, count: Double, roles: [Medusa.AdminRbacRole], estimateCount: Double? = nil) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.roles = roles
            self.estimateCount = estimateCount
        }
    }
}
