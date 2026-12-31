public import Medusa_Contracts_1
public import Medusa_Types_1
public import Medusa_Types_2

extension Medusa.Path.Admin.Claim {
    public struct Request: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Claim {
    public var request: Medusa.Path.Admin.Claim.Request { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Claim.Request {
    public func create(
        fields: String? = nil,
        id: MedusaContracts1.Admin.Claims.Request.Request.CreateQuery.Id? = nil,
        status: MedusaContracts1.Admin.Claims.Request.Request.CreateQuery.Status? = nil,
        createdAt: MedusaContracts1.Admin.Claims.Request.Request.CreateQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts1.Admin.Claims.Request.Request.CreateQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts1.Admin.Claims.Request.Request.CreateQuery.DeletedAt? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminClaimRequestResponse {
        try await self.contract.admin.claims.request.create(
            id: self.id,
            MedusaContracts1.Admin.Claims.Request.Request.CreateQuery(fields: fields, id: id, status: status, createdAt: createdAt, updatedAt: updatedAt, deletedAt: deletedAt)
        )
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminClaimDeleteResponse { try await self.contract.admin.claims.request.delete(id: self.id) }
}
