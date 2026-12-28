public import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct Upload: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func upload(_ id: String) -> Medusa.Path.Admin.Upload { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Upload {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminFileResponse {
        try await self.contract.admin.uploads.get(id: self.id, MedusaContracts5.Admin.Uploads.Request.GetQuery(fields: fields))
    }

    public func delete() async throws(Medusa.Failure) -> MedusaContracts5.Admin.Uploads.Reply.Delete { try await self.contract.admin.uploads.delete(id: self.id) }
}
