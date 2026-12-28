public import Medusa_Contracts_4
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct RefundReason: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func refundReason(_ id: String) -> Medusa.Path.Admin.RefundReason { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.RefundReason {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.RefundReasonResponse {
        try await self.contract.admin.refundReasons.get(id: self.id, MedusaContracts4.Admin.RefundReasons.Request.GetQuery(fields: fields))
    }

    public func update(
        _ query: MedusaContracts4.Admin.RefundReasons.Request.UpdateQuery,
        _ request: MedusaContracts4.Admin.RefundReasons.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.RefundReasonResponse {
        try await self.contract.admin.refundReasons.update(id: self.id, query, request)
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminRefundReasonDeleteResponse { try await self.contract.admin.refundReasons.delete(id: self.id) }
}
