import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin.DraftOrder.Edit {
    public struct Confirm: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.DraftOrder.Edit {
    public var confirm: Medusa.Path.Admin.DraftOrder.Edit.Confirm { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.DraftOrder.Edit.Confirm {
    public func create() async throws(Medusa.Failure) { try await self.contract.admin.draftOrders.edit.confirm.create(id: self.id) }
}
