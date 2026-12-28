import Medusa_Contracts_4
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct PropertyLabels: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var propertyLabels: Medusa.Path.Admin.PropertyLabels { .init(contract: contract) }
}

extension Medusa.Path.Admin.PropertyLabels {
    public func list(
        entity: String? = nil,
        property: String? = nil,
        q: String? = nil,
        limit: Double? = nil,
        offset: Double? = nil,
        order: String? = nil,
        withDeleted: Bool? = nil,
        fields: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminPropertyLabelListResponse {
        try await self.contract.admin.propertyLabels.list(
            MedusaContracts4.Admin.PropertyLabels.Request.ListQuery(entity: entity, property: property, q: q, limit: limit, offset: offset, order: order, withDeleted: withDeleted, fields: fields)
        )
    }

    public func create(entity: String, property: String, label: String, description: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminPropertyLabelResponse {
        try await self.contract.admin.propertyLabels.create(MedusaContracts4.Admin.PropertyLabels.Request.Create(entity: entity, property: property, label: label, description: description))
    }
}
