public import JSON
import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct Store: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func store(_ id: String) -> Medusa.Path.Admin.Store { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Store {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminStoreResponse {
        try await self.contract.admin.stores.get(id: self.id, MedusaContracts5.Admin.Stores.Request.GetQuery(fields: fields))
    }

    public func update(
        fields: String? = nil,
        name: String? = nil,
        supportedCurrencies: [Medusa.AdminUpdateStoreSupportedCurrency]? = nil,
        defaultSalesChannelId: String? = nil,
        defaultRegionId: String? = nil,
        defaultLocationId: String? = nil,
        metadata: JSON? = nil,
        supportedLocales: [Medusa.AdminUpdateStoreSupportedLocale]? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminStoreResponse {
        try await self.contract.admin.stores.update(
            id: self.id,
            MedusaContracts5.Admin.Stores.Request.UpdateQuery(fields: fields),
            MedusaContracts5.Admin.Stores.Request.Update(
                name: name,
                supportedCurrencies: supportedCurrencies,
                defaultSalesChannelId: defaultSalesChannelId,
                defaultRegionId: defaultRegionId,
                defaultLocationId: defaultLocationId,
                metadata: metadata,
                supportedLocales: supportedLocales
            )
        )
    }
}
