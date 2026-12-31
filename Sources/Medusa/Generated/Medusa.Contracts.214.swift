public import Medusa_Contracts_2
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct OrderEdit: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func orderEdit(_ id: String) -> Medusa.Path.Admin.OrderEdit { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.OrderEdit {
    public func delete() async throws(Medusa.Failure) -> MedusaContracts2.Admin.OrderEdits.Reply.Delete { try await self.contract.admin.orderEdits.delete(id: self.id) }

    public func confirm() async throws(Medusa.Failure) -> Medusa.AdminOrderEditPreviewResponse { try await self.contract.admin.orderEdits.confirm(id: self.id) }

    public func request(noNotification: Bool? = nil) async throws(Medusa.Failure) -> Medusa.AdminOrderEditPreviewResponse {
        try await self.contract.admin.orderEdits.request(id: self.id, MedusaContracts2.Admin.OrderEdits.RequestValues.Request(noNotification: noNotification))
    }
}
