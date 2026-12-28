public import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin.Invites {
    public struct Accept: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Invites {
    public var accept: Medusa.Path.Admin.Invites.Accept { .init(contract: contract) }
}

extension Medusa.Path.Admin.Invites.Accept {
    public func create(
        _ query: MedusaContracts2.Admin.Invites.Accept.Request.CreateQuery,
        _ request: MedusaContracts2.Admin.Invites.Accept.Request.Create
    ) async throws(Medusa.Failure) -> MedusaContracts2.Admin.Invites.Accept.Reply.Create {
        try await self.contract.admin.invites.accept.create(query, request)
    }
}
