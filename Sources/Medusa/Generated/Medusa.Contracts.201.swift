public import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin.FulfillmentSet {
    public struct ServiceZone: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let zoneId: String
    }
}

extension Medusa.Path.Admin.FulfillmentSet {
    public func serviceZone(_ zoneId: String) -> Medusa.Path.Admin.FulfillmentSet.ServiceZone { .init(contract: contract, id: id, zoneId: zoneId) }
}

extension Medusa.Path.Admin.FulfillmentSet.ServiceZone {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminServiceZoneResponse {
        try await self.contract.admin.fulfillmentSets.serviceZones.get(id: self.id, zoneId: self.zoneId, MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.GetQuery(fields: fields))
    }

    public func update(
        _ query: MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.UpdateQuery,
        _ request: MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminFulfillmentSetResponse {
        try await self.contract.admin.fulfillmentSets.serviceZones.update(id: self.id, zoneId: self.zoneId, query, request)
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminServiceZoneDeleteResponse { try await self.contract.admin.fulfillmentSets.serviceZones.delete(id: self.id, zoneId: self.zoneId) }
}
