public import JSON
import Medusa_Contracts_4
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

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

    public func update(label: String, value: String, fields: String? = nil, description: String? = nil, metadata: JSON? = nil) async throws(Medusa.Failure) -> Medusa.AdminReturnReasonResponse {
        try await self.contract.admin.returnReasons.update(
            id: self.id,
            MedusaContracts4.Admin.ReturnReasons.Request.UpdateQuery(fields: fields),
            MedusaContracts4.Admin.ReturnReasons.Request.Update(label: label, value: value, description: description, metadata: metadata)
        )
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminReturnReasonDeleteResponse { try await self.contract.admin.returnReasons.delete(id: self.id) }
}
