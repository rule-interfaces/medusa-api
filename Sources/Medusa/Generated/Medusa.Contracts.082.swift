public import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.InventoryItems {
    public struct Export: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.InventoryItems {
    public var export: Medusa.Path.Admin.InventoryItems.Export { .init(contract: contract) }
}

extension Medusa.Path.Admin.InventoryItems.Export {
    public func create(
        id: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Id? = nil,
        q: String? = nil,
        sku: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Sku? = nil,
        originCountry: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.OriginCountry? = nil,
        midCode: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.MidCode? = nil,
        hsCode: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.HsCode? = nil,
        material: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Material? = nil,
        requiresShipping: Bool? = nil,
        weight: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Weight? = nil,
        length: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Length? = nil,
        height: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Height? = nil,
        width: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Width? = nil,
        locationLevels: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.LocationLevels? = nil,
        limit: Double? = nil,
        offset: Double? = nil,
        order: String? = nil,
        withDeleted: Bool? = nil,
        fields: String? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminExportInventoryItemResponse {
        try await self.contract.admin.inventoryItems.export.create(
            MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery(
                id: id,
                q: q,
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
