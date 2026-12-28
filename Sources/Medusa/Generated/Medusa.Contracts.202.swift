public import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct Fulfillment: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func fulfillment(_ id: String) -> Medusa.Path.Admin.Fulfillment { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Fulfillment {
    public func cancel(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminFulfillmentResponse {
        try await self.contract.admin.fulfillments.cancel(id: self.id, MedusaContracts2.Admin.Fulfillments.Request.CancelQuery(fields: fields))
    }

    public func shipment(
        _ query: MedusaContracts2.Admin.Fulfillments.Request.ShipmentQuery,
        _ request: MedusaContracts2.Admin.Fulfillments.Request.Shipment
    ) async throws(Medusa.Failure) -> Medusa.AdminFulfillmentResponse {
        try await self.contract.admin.fulfillments.shipment(id: self.id, query, request)
    }
}
