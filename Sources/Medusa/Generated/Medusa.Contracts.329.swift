public import Medusa_Types

extension Medusa.Path.Auth {
    public struct Session: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Auth {
    public var session: Medusa.Path.Auth.Session { .init(contract: contract) }
}

extension Medusa.Path.Auth.Session {
    public func create() async throws(Medusa.Failure) -> MedusaContracts.API.Auth.Session.Reply.Create { try await self.contract.auth.session.create() }

    public func delete() async throws(Medusa.Failure) -> MedusaContracts.API.Auth.Session.Reply.Delete { try await self.contract.auth.session.delete() }
}
