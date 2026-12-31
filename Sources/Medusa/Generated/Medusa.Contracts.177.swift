import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin.DraftOrder.Edit {
    public struct Promotions: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.DraftOrder.Edit {
    public var promotions: Medusa.Path.Admin.DraftOrder.Edit.Promotions { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.DraftOrder.Edit.Promotions {
    public func create(promoCodes: [String]) async throws(Medusa.Failure) -> Medusa.AdminDraftOrderPreviewResponse {
        try await self.contract.admin.draftOrders.edit.promotions.create(id: self.id, MedusaContracts2.Admin.DraftOrders.Edit.Promotions.Request.Create(promoCodes: promoCodes))
    }

    public func delete(promoCodes: [String]) async throws(Medusa.Failure) -> Medusa.AdminDraftOrderPreviewResponse {
        try await self.contract.admin.draftOrders.edit.promotions.delete(id: self.id, MedusaContracts2.Admin.DraftOrders.Edit.Promotions.Request.Delete(promoCodes: promoCodes))
    }
}
