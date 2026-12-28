public import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin.Layouts {
    public struct Configurations: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Layouts {
    public var configurations: Medusa.Path.Admin.Layouts.Configurations { .init(contract: contract) }
}

extension Medusa.Path.Admin.Layouts.Configurations {
    public func list(
        id: MedusaContracts2.Admin.Layouts.Configurations.Request.ListQuery.Id? = nil,
        zone: MedusaContracts2.Admin.Layouts.Configurations.Request.ListQuery.Zone? = nil,
        userId: MedusaContracts2.Admin.Layouts.Configurations.Request.ListQuery.UserId? = nil,
        isSystemDefault: Bool? = nil,
        limit: Double? = nil,
        offset: Double? = nil,
        order: String? = nil,
        withDeleted: Bool? = nil,
        fields: String? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts2.Admin.Layouts.Configurations.Reply.List {
        try await self.contract.admin.layouts.configurations.list(
            MedusaContracts2.Admin.Layouts.Configurations.Request.ListQuery(
                id: id,
                zone: zone,
                userId: userId,
                isSystemDefault: isSystemDefault,
                limit: limit,
                offset: offset,
                order: order,
                withDeleted: withDeleted,
                fields: fields,
                and: and,
                or: or
            )
        )
    }
}
