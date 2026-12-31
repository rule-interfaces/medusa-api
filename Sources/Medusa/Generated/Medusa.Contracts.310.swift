public import Medusa_Contracts_5
public import Medusa_Types_2

extension Medusa.Path.Admin.View {
    public struct Configuration: Sendable {
        package let contract: MedusaContracts.API
        package let entity: String
        package let id: String
    }
}

extension Medusa.Path.Admin.View {
    public func configuration(_ id: String) -> Medusa.Path.Admin.View.Configuration { .init(contract: contract, entity: entity, id: id) }
}

extension Medusa.Path.Admin.View.Configuration {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminViewConfigurationResponse {
        try await self.contract.admin.views.configurations.get(entity: self.entity, id: self.id, MedusaContracts5.Admin.Views.Configurations.Request.GetQuery(fields: fields))
    }

    public func update(
        setActive: Bool? = nil,
        name: String? = nil,
        isSystemDefault: Bool? = nil,
        configuration: MedusaContracts5.Admin.Views.Configurations.Request.Update.Configuration? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminViewConfigurationResponse {
        try await self.contract.admin.views.configurations.update(
            entity: self.entity,
            id: self.id,
            MedusaContracts5.Admin.Views.Configurations.Request.Update(setActive: setActive, name: name, isSystemDefault: isSystemDefault, configuration: configuration)
        )
    }

    public func delete() async throws(Medusa.Failure) -> MedusaContracts5.Admin.Views.Configurations.Reply.Delete {
        try await self.contract.admin.views.configurations.delete(entity: self.entity, id: self.id)
    }
}
