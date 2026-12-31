public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminStoreCreditAccountResponse: Hashable, Sendable, JSON.Coded {
        public var storeCreditAccount: Medusa.AdminStoreCreditAccount

        public init(storeCreditAccount: Medusa.AdminStoreCreditAccount) {
            self.storeCreditAccount = storeCreditAccount
        }
    }
}
