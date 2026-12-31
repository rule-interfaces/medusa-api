import Medusa_Contracts_4
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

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

    public func update(fields: String? = nil, label: String? = nil, description: String? = nil, code: String? = nil) async throws(Medusa.Failure) -> Medusa.RefundReasonResponse {
        try await self.contract.admin.refundReasons.update(
            id: self.id,
            MedusaContracts4.Admin.RefundReasons.Request.UpdateQuery(fields: fields),
            MedusaContracts4.Admin.RefundReasons.Request.Update(label: label, description: description, code: code)
        )
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminRefundReasonDeleteResponse { try await self.contract.admin.refundReasons.delete(id: self.id) }
}
