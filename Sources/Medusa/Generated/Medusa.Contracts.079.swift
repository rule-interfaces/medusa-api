import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct Index: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var index: Medusa.Path.Admin.Index { .init(contract: contract) }
}

extension Medusa.Path.Admin.Index {
    public struct Details: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Index {
    public var details: Medusa.Path.Admin.Index.Details { .init(contract: contract) }
}

extension Medusa.Path.Admin.Index.Details {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Medusa.Failure) -> Medusa.AdminIndexDetailsResponse { try await self.contract.admin.index.details.get() }
}
