public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminUserResponse: Hashable, Sendable, JSON.Coded {
        public var user: Medusa.AdminUser

        public init(user: Medusa.AdminUser) {
            self.user = user
        }
    }
}
