import Medusa_Contracts_1
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct Claim: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func claim(_ id: String) -> Medusa.Path.Admin.Claim { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Claim {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminClaimResponse {
        try await self.contract.admin.claims.get(id: self.id, MedusaContracts1.Admin.Claims.RequestValues.GetQuery(fields: fields))
    }

    public func cancel(noNotification: Bool? = nil) async throws(Medusa.Failure) -> Medusa.AdminClaimResponse {
        try await self.contract.admin.claims.cancel(id: self.id, MedusaContracts1.Admin.Claims.RequestValues.Cancel(noNotification: noNotification))
    }
}
