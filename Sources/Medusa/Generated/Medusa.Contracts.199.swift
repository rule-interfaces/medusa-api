public import Medusa_Contracts_2
public import Medusa_Types_2

extension Medusa.Path.Admin.FulfillmentSet {
    public struct ServiceZones: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.FulfillmentSet {
    public var serviceZones: Medusa.Path.Admin.FulfillmentSet.ServiceZones { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.FulfillmentSet.ServiceZones {
    public func create(
        name: String,
        geoZones: [MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create.GeoZones],
        fields: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminFulfillmentSetResponse {
        try await self.contract.admin.fulfillmentSets.serviceZones.create(
            id: self.id,
            MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.CreateQuery(fields: fields),
            MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create(name: name, geoZones: geoZones)
        )
    }
}
