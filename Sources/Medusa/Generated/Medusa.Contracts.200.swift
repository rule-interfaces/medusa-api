public import Medusa_Contracts_2
public import Medusa_Types_2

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
        fields: String? = nil,
        name: String? = nil,
        geoZones: [MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update.GeoZones]? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminFulfillmentSetResponse {
        try await self.contract.admin.fulfillmentSets.serviceZones.update(
            id: self.id,
            zoneId: self.zoneId,
            MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.UpdateQuery(fields: fields),
            MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update(name: name, geoZones: geoZones)
        )
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminServiceZoneDeleteResponse { try await self.contract.admin.fulfillmentSets.serviceZones.delete(id: self.id, zoneId: self.zoneId) }
}
