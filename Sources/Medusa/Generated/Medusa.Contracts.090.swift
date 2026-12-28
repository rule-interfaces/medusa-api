import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct Modules: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var modules: Medusa.Path.Admin.Modules { .init(contract: contract) }
}

extension Medusa.Path.Admin.Modules {
    public func get() async throws(Medusa.Failure) -> Medusa.AdminModulesListResponse { try await self.contract.admin.modules.get() }
}
