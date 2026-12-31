public import Coder
public import Email
public import Medusa_Contracts_2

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
        token: String,
        fields: String? = nil,
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        firstName: String? = nil,
        lastName: String? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts2.Admin.Invites.Accept.Reply.Create {
        try await self.contract.admin.invites.accept.create(
            MedusaContracts2.Admin.Invites.Accept.Request.CreateQuery(token: token, fields: fields),
            MedusaContracts2.Admin.Invites.Accept.Request.Create(email: email, firstName: firstName, lastName: lastName)
        )
    }
}
