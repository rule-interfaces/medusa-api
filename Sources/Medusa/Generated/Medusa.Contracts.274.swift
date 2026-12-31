public import JSON
import Medusa_Contracts_4
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct Return: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func `return`(_ id: String) -> Medusa.Path.Admin.Return { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Return {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminReturnResponse {
        try await self.contract.admin.returns.get(id: self.id, MedusaContracts4.Admin.Returns.RequestValues.GetQuery(fields: fields))
    }

    public func update(fields: String? = nil, locationId: String? = nil, noNotification: Bool? = nil, metadata: JSON? = nil) async throws(Medusa.Failure) -> Medusa.AdminReturnPreviewResponse {
        try await self.contract.admin.returns.update(
            id: self.id,
            MedusaContracts4.Admin.Returns.RequestValues.UpdateQuery(fields: fields),
            MedusaContracts4.Admin.Returns.RequestValues.Update(locationId: locationId, noNotification: noNotification, metadata: metadata)
        )
    }

    public func cancel(noNotification: Bool? = nil) async throws(Medusa.Failure) -> Medusa.AdminReturnResponse {
        try await self.contract.admin.returns.cancel(id: self.id, MedusaContracts4.Admin.Returns.RequestValues.Cancel(noNotification: noNotification))
    }
}
