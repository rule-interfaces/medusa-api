import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin.DraftOrder.Edit {
    public struct Request: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.DraftOrder.Edit {
    public var request: Medusa.Path.Admin.DraftOrder.Edit.Request { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.DraftOrder.Edit.Request {
    public func create() async throws(Medusa.Failure) { try await self.contract.admin.draftOrders.edit.request.create(id: self.id) }
}
