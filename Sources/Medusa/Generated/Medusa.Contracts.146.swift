import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct Views: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var views: Medusa.Path.Admin.Views { .init(contract: contract) }
}

extension Medusa.Path.Admin.Views {
    public struct Entities: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Views {
    public var entities: Medusa.Path.Admin.Views.Entities { .init(contract: contract) }
}

extension Medusa.Path.Admin.Views.Entities {
    public func get() async throws(Medusa.Failure) -> Medusa.AdminEntityListResponse { try await self.contract.admin.views.entities.get() }
}
