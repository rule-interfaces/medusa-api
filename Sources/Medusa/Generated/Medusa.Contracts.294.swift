public import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct StockLocation: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func stockLocation(_ id: String) -> Medusa.Path.Admin.StockLocation { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.StockLocation {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminStockLocationResponse {
        try await self.contract.admin.stockLocations.get(id: self.id, MedusaContracts5.Admin.StockLocations.Request.GetQuery(fields: fields))
    }

    public func update(
        _ query: MedusaContracts5.Admin.StockLocations.Request.UpdateQuery,
        _ request: MedusaContracts5.Admin.StockLocations.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminStockLocationResponse {
        try await self.contract.admin.stockLocations.update(id: self.id, query, request)
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminStockLocationDeleteResponse { try await self.contract.admin.stockLocations.delete(id: self.id) }

    public func fulfillmentProviders(
        _ query: MedusaContracts5.Admin.StockLocations.Request.FulfillmentProvidersQuery,
        _ request: MedusaContracts5.Admin.StockLocations.Request.FulfillmentProviders
    ) async throws(Medusa.Failure) -> Medusa.AdminStockLocationResponse {
        try await self.contract.admin.stockLocations.fulfillmentProviders(id: self.id, query, request)
    }

    public func fulfillmentSets(
        _ query: MedusaContracts5.Admin.StockLocations.Request.FulfillmentSetsQuery,
        _ request: MedusaContracts5.Admin.StockLocations.Request.FulfillmentSets
    ) async throws(Medusa.Failure) -> Medusa.AdminStockLocationResponse {
        try await self.contract.admin.stockLocations.fulfillmentSets(id: self.id, query, request)
    }

    public func salesChannels(
        _ query: MedusaContracts5.Admin.StockLocations.Request.SalesChannelsQuery,
        _ request: MedusaContracts5.Admin.StockLocations.Request.SalesChannels
    ) async throws(Medusa.Failure) -> Medusa.AdminStockLocationResponse {
        try await self.contract.admin.stockLocations.salesChannels(id: self.id, query, request)
    }
}
