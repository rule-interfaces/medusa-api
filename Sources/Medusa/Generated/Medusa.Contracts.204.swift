import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin.GiftCard {
    public struct Orders: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.GiftCard {
    public var orders: Medusa.Path.Admin.GiftCard.Orders { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.GiftCard.Orders {
    public func get() async throws(Medusa.Failure) { try await self.contract.admin.giftCards.orders.get(id: self.id) }
}
