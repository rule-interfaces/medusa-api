public import Medusa_Contracts_2
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct Invite: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func invite(_ id: String) -> Medusa.Path.Admin.Invite { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Invite {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminInviteResponse {
        try await self.contract.admin.invites.get(id: self.id, MedusaContracts2.Admin.Invites.Request.GetQuery(fields: fields))
    }

    public func delete() async throws(Medusa.Failure) -> MedusaContracts2.Admin.Invites.Reply.Delete { try await self.contract.admin.invites.delete(id: self.id) }

    public func resend(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminInviteResponse {
        try await self.contract.admin.invites.resend(id: self.id, MedusaContracts2.Admin.Invites.Request.ResendQuery(fields: fields))
    }
}
