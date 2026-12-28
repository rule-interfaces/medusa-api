import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin.DraftOrder {
    public struct Edit: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.DraftOrder {
    public var edit: Medusa.Path.Admin.DraftOrder.Edit { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.DraftOrder.Edit {
    public func create() async throws(Medusa.Failure) { try await self.contract.admin.draftOrders.edit.create(id: self.id) }

    public func delete() async throws(Medusa.Failure) { try await self.contract.admin.draftOrders.edit.delete(id: self.id) }
}
