public import JSON
public import Medusa_Contracts_2
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct GiftCard: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func giftCard(_ id: String) -> Medusa.Path.Admin.GiftCard { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.GiftCard {
    public func get() async throws(Medusa.Failure) -> Medusa.AdminGiftCardResponse { try await self.contract.admin.giftCards.get(id: self.id) }

    public func update(
        status: MedusaContracts2.Admin.GiftCards.Request.Update.Status? = nil,
        value: Double? = nil,
        customerId: String? = nil,
        currencyCode: String? = nil,
        note: String? = nil,
        expiresAt: String? = nil,
        metadata: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminGiftCardResponse {
        try await self.contract.admin.giftCards.update(
            id: self.id,
            MedusaContracts2.Admin.GiftCards.Request.Update(status: status, value: value, customerId: customerId, currencyCode: currencyCode, note: note, expiresAt: expiresAt, metadata: metadata)
        )
    }
}
