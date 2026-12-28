public import Medusa_Contracts_2
public import Medusa_Types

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
        _ query: MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.CreateQuery,
        _ request: MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminFulfillmentSetResponse {
        try await self.contract.admin.fulfillmentSets.serviceZones.create(id: self.id, query, request)
    }
}
