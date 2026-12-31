public import JSON
public import Medusa_Contracts_2
public import Medusa_Types_1
public import Medusa_Types_2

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
        fields: String? = nil,
        sku: String? = nil,
        hsCode: String? = nil,
        weight: Double? = nil,
        length: Double? = nil,
        height: Double? = nil,
        width: Double? = nil,
        originCountry: String? = nil,
        midCode: String? = nil,
        material: String? = nil,
        title: String? = nil,
        description: String? = nil,
        requiresShipping: Bool? = nil,
        thumbnail: String? = nil,
        metadata: JSON? = nil,
        locationLevels: [Medusa.AdminBatchCreateInventoryItemLocationLevels]? = nil,
        unitOfMeasure: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminInventoryItemResponse {
        try await self.contract.admin.inventoryItems.create(
            MedusaContracts2.Admin.InventoryItems.Request.CreateQuery(fields: fields),
            MedusaContracts2.Admin.InventoryItems.Request.Create(
                sku: sku,
                hsCode: hsCode,
                weight: weight,
                length: length,
                height: height,
                width: width,
                originCountry: originCountry,
                midCode: midCode,
                material: material,
                title: title,
                description: description,
                requiresShipping: requiresShipping,
                thumbnail: thumbnail,
                metadata: metadata,
                locationLevels: locationLevels,
                unitOfMeasure: unitOfMeasure
            )
        )
    }
}
