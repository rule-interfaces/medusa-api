public import Medusa_Types

extension Medusa.Path.Store {
    public struct GiftCards: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var giftCards: Medusa.Path.Store.GiftCards { .init(contract: contract) }
}
