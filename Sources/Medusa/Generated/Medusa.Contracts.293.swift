public import JSON
import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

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
        fields: String? = nil,
        name: String? = nil,
        address: Medusa.AdminUpsertStockLocationAddress? = nil,
        addressId: String? = nil,
        metadata: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminStockLocationResponse {
        try await self.contract.admin.stockLocations.update(
            id: self.id,
            MedusaContracts5.Admin.StockLocations.Request.UpdateQuery(fields: fields),
            MedusaContracts5.Admin.StockLocations.Request.Update(name: name, address: address, addressId: addressId, metadata: metadata)
        )
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminStockLocationDeleteResponse { try await self.contract.admin.stockLocations.delete(id: self.id) }

    public func fulfillmentProviders(fields: String? = nil, add: [String]? = nil, remove: [String]? = nil) async throws(Medusa.Failure) -> Medusa.AdminStockLocationResponse {
        try await self.contract.admin.stockLocations.fulfillmentProviders(
            id: self.id,
            MedusaContracts5.Admin.StockLocations.Request.FulfillmentProvidersQuery(fields: fields),
            MedusaContracts5.Admin.StockLocations.Request.FulfillmentProviders(add: add, remove: remove)
        )
    }

    public func fulfillmentSets(name: String, type: String, fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminStockLocationResponse {
        try await self.contract.admin.stockLocations.fulfillmentSets(
            id: self.id,
            MedusaContracts5.Admin.StockLocations.Request.FulfillmentSetsQuery(fields: fields),
            MedusaContracts5.Admin.StockLocations.Request.FulfillmentSets(name: name, type: type)
        )
    }

    public func salesChannels(fields: String? = nil, add: [String]? = nil, remove: [String]? = nil) async throws(Medusa.Failure) -> Medusa.AdminStockLocationResponse {
        try await self.contract.admin.stockLocations.salesChannels(
            id: self.id,
            MedusaContracts5.Admin.StockLocations.Request.SalesChannelsQuery(fields: fields),
            MedusaContracts5.Admin.StockLocations.Request.SalesChannels(add: add, remove: remove)
        )
    }
}
