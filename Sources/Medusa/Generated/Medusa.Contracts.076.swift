public import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct FulfillmentProviders: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var fulfillmentProviders: Medusa.Path.Admin.FulfillmentProviders { .init(contract: contract) }
}

extension Medusa.Path.Admin.FulfillmentProviders {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        id: MedusaContracts2.Admin.FulfillmentProviders.Request.ListQuery.Id? = nil,
        isEnabled: Bool? = nil,
        q: String? = nil,
        stockLocationId: MedusaContracts2.Admin.FulfillmentProviders.Request.ListQuery.StockLocationId? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminFulfillmentProviderListResponse {
        try await self.contract.admin.fulfillmentProviders.list(
            MedusaContracts2.Admin.FulfillmentProviders.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                id: id,
                isEnabled: isEnabled,
                q: q,
                stockLocationId: stockLocationId,
                withDeleted: withDeleted
            )
        )
    }
}
