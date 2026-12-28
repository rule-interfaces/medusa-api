public import Medusa_Contracts_5
public import Medusa_Types

extension Medusa.Path.Admin.View.Configurations {
    public struct Active: Sendable {
        package let contract: MedusaContracts.API
        package let entity: String
    }
}

extension Medusa.Path.Admin.View.Configurations {
    public var active: Medusa.Path.Admin.View.Configurations.Active { .init(contract: contract, entity: entity) }
}

extension Medusa.Path.Admin.View.Configurations.Active {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> MedusaContracts5.Admin.Views.Configurations.Active.Reply.Get {
        try await self.contract.admin.views.configurations.active.get(entity: self.entity, MedusaContracts5.Admin.Views.Configurations.Active.Request.GetQuery(fields: fields))
    }

    public func update(viewConfigurationId: String) async throws(Medusa.Failure) -> MedusaContracts5.Admin.Views.Configurations.Active.Reply.Update {
        try await self.contract.admin.views.configurations.active.update(
            entity: self.entity,
            MedusaContracts5.Admin.Views.Configurations.Active.Request.Update(viewConfigurationId: viewConfigurationId)
        )
    }
}
