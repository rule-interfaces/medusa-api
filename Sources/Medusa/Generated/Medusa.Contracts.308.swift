public import Medusa_Contracts_5
public import Medusa_Types_2

extension Medusa.Path.Admin.View {
    public struct Configurations: Sendable {
        package let contract: MedusaContracts.API
        package let entity: String
    }
}

extension Medusa.Path.Admin.View {
    public var configurations: Medusa.Path.Admin.View.Configurations { .init(contract: contract, entity: entity) }
}

extension Medusa.Path.Admin.View.Configurations {
    public func list(
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        withDeleted: Bool? = nil,
        id: MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.Id? = nil,
        entity: MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.Entity? = nil,
        name: MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.Name? = nil,
        userId: MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.UserId? = nil,
        isSystemDefault: Bool? = nil,
        createdAt: MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.UpdatedAt? = nil,
        fields: String? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts5.Admin.Views.Configurations.Reply.List {
        try await self.contract.admin.views.configurations.list(
            entity: self.entity,
            MedusaContracts5.Admin.Views.Configurations.Request.ListQuery(
                offset: offset,
                limit: limit,
                order: order,
                withDeleted: withDeleted,
                id: id,
                entity: entity,
                name: name,
                userId: userId,
                isSystemDefault: isSystemDefault,
                createdAt: createdAt,
                updatedAt: updatedAt,
                fields: fields,
                and: and,
                or: or
            )
        )
    }

    public func create(
        isSystemDefault: Bool? = nil,
        setActive: Bool? = nil,
        configuration: MedusaContracts5.Admin.Views.Configurations.Request.Create.Configuration? = nil,
        name: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminViewConfigurationResponse {
        try await self.contract.admin.views.configurations.create(
            entity: self.entity,
            MedusaContracts5.Admin.Views.Configurations.Request.Create(isSystemDefault: isSystemDefault, setActive: setActive, configuration: configuration, name: name)
        )
    }
}
