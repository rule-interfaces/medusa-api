public import JSON
public import Medusa_Contracts_2
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct InventoryItem: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func inventoryItem(_ id: String) -> Medusa.Path.Admin.InventoryItem { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.InventoryItem {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminInventoryItemResponse {
        try await self.contract.admin.inventoryItems.get(id: self.id, MedusaContracts2.Admin.InventoryItems.Request.GetQuery(fields: fields))
    }

    public func update(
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
        unitOfMeasure: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminInventoryItemResponse {
        try await self.contract.admin.inventoryItems.update(
            id: self.id,
            MedusaContracts2.Admin.InventoryItems.Request.UpdateQuery(fields: fields),
            MedusaContracts2.Admin.InventoryItems.Request.Update(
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
                unitOfMeasure: unitOfMeasure
            )
        )
    }

    public func delete() async throws(Medusa.Failure) -> MedusaContracts2.Admin.InventoryItems.Reply.Delete { try await self.contract.admin.inventoryItems.delete(id: self.id) }
}
