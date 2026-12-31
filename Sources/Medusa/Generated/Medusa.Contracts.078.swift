public import JSON
public import Medusa_Contracts_2
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct GiftCards: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var giftCards: Medusa.Path.Admin.GiftCards { .init(contract: contract) }
}

extension Medusa.Path.Admin.GiftCards {
    public func list(
        id: MedusaContracts2.Admin.GiftCards.Request.ListQuery.Id? = nil,
        customerId: MedusaContracts2.Admin.GiftCards.Request.ListQuery.CustomerId? = nil,
        createdAt: MedusaContracts2.Admin.GiftCards.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts2.Admin.GiftCards.Request.ListQuery.UpdatedAt? = nil,
        limit: Double? = nil,
        offset: Double? = nil,
        order: String? = nil,
        fields: String? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminGiftCardsResponse {
        try await self.contract.admin.giftCards.list(
            MedusaContracts2.Admin.GiftCards.Request.ListQuery(
                id: id,
                customerId: customerId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                limit: limit,
                offset: offset,
                order: order,
                fields: fields,
                and: and,
                or: or,
                withDeleted: withDeleted
            )
        )
    }

    public func create(
        code: String,
        value: Double,
        currencyCode: String,
        expiresAt: String,
        referenceId: String,
        reference: String,
        lineItemId: String,
        customerId: String,
        metadata: JSON
    ) async throws(Medusa.Failure) -> Medusa.AdminGiftCardResponse {
        try await self.contract.admin.giftCards.create(
            MedusaContracts2.Admin.GiftCards.Request.Create(
                code: code,
                value: value,
                currencyCode: currencyCode,
                expiresAt: expiresAt,
                referenceId: referenceId,
                reference: reference,
                lineItemId: lineItemId,
                customerId: customerId,
                metadata: metadata
            )
        )
    }
}
