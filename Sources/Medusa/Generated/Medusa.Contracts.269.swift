import Medusa_Contracts_4
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct PropertyLabel: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func propertyLabel(_ id: String) -> Medusa.Path.Admin.PropertyLabel { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.PropertyLabel {
    public func get() async throws(Medusa.Failure) -> Medusa.AdminPropertyLabelResponse { try await self.contract.admin.propertyLabels.get(id: self.id) }

    public func update(label: String? = nil, description: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminPropertyLabelResponse {
        try await self.contract.admin.propertyLabels.update(id: self.id, MedusaContracts4.Admin.PropertyLabels.Request.Update(label: label, description: description))
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminPropertyLabelDeleteResponse { try await self.contract.admin.propertyLabels.delete(id: self.id) }
}
