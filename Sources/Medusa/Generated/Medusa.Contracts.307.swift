import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin.View {
    public struct Columns: Sendable {
        package let contract: MedusaContracts.API
        package let entity: String
    }
}

extension Medusa.Path.Admin.View {
    public var columns: Medusa.Path.Admin.View.Columns { .init(contract: contract, entity: entity) }
}

extension Medusa.Path.Admin.View.Columns {
    public func get() async throws(Medusa.Failure) -> Medusa.AdminViewsEntityColumnsResponse { try await self.contract.admin.views.columns.get(entity: self.entity) }
}
