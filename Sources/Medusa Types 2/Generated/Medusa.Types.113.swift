public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreClaimStoreCreditAccountResponse: Hashable, Sendable, JSON.Coded {
        public var storeCreditAccount: Medusa.StoreStoreCreditAccount

        public init(storeCreditAccount: Medusa.StoreStoreCreditAccount) {
            self.storeCreditAccount = storeCreditAccount
        }
    }
}
