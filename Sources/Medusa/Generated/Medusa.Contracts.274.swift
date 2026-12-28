public import Medusa_Contracts_4
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct ReturnReason: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func returnReason(_ id: String) -> Medusa.Path.Admin.ReturnReason { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.ReturnReason {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminReturnReasonResponse {
        try await self.contract.admin.returnReasons.get(id: self.id, MedusaContracts4.Admin.ReturnReasons.Request.GetQuery(fields: fields))
    }

    public func update(
        _ query: MedusaContracts4.Admin.ReturnReasons.Request.UpdateQuery,
        _ request: MedusaContracts4.Admin.ReturnReasons.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminReturnReasonResponse {
        try await self.contract.admin.returnReasons.update(id: self.id, query, request)
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminReturnReasonDeleteResponse { try await self.contract.admin.returnReasons.delete(id: self.id) }
}
