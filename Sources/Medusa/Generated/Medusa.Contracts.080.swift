public import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin.Index {
    public struct Sync: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Index {
    public var sync: Medusa.Path.Admin.Index.Sync { .init(contract: contract) }
}

extension Medusa.Path.Admin.Index.Sync {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(strategy: MedusaContracts2.Admin.Index.Sync.Request.Create.Strategy) async throws(Medusa.Failure) -> String {
        try await self.contract.admin.index.sync.create(MedusaContracts2.Admin.Index.Sync.Request.Create(strategy: strategy))
    }
}
