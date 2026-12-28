public import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct InventoryItems: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var inventoryItems: Medusa.Path.Admin.InventoryItems { .init(contract: contract) }
}

extension Medusa.Path.Admin.InventoryItems {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        q: String? = nil,
        id: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Id? = nil,
        sku: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Sku? = nil,
        originCountry: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.OriginCountry? = nil,
        midCode: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.MidCode? = nil,
        hsCode: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.HsCode? = nil,
        material: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Material? = nil,
        requiresShipping: Bool? = nil,
        weight: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Weight? = nil,
        length: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Length? = nil,
        height: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Height? = nil,
        width: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Width? = nil,
        locationLevels: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.LocationLevels? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts2.Admin.InventoryItems.Reply.List {
        try await self.contract.admin.inventoryItems.list(
            MedusaContracts2.Admin.InventoryItems.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                q: q,
                id: id,
                sku: sku,
                originCountry: originCountry,
                midCode: midCode,
                hsCode: hsCode,
                material: material,
                requiresShipping: requiresShipping,
                weight: weight,
                length: length,
                height: height,
                width: width,
                locationLevels: locationLevels,
                and: and,
                or: or,
                withDeleted: withDeleted
            )
        )
    }

    public func create(
        _ query: MedusaContracts2.Admin.InventoryItems.Request.CreateQuery,
        _ request: MedusaContracts2.Admin.InventoryItems.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminInventoryItemResponse {
        try await self.contract.admin.inventoryItems.create(query, request)
    }
}
