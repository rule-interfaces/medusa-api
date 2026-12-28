import Medusa_Contracts_3
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct Plugins: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var plugins: Medusa.Path.Admin.Plugins { .init(contract: contract) }
}

extension Medusa.Path.Admin.Plugins {
    public func get() async throws(Medusa.Failure) -> Medusa.AdminPluginsListResponse { try await self.contract.admin.plugins.get() }
}
