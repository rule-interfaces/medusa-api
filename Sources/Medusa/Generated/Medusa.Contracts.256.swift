public import JSON
import Medusa_Contracts_3
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

extension Medusa.Path.Admin.Product {
    public struct Variant: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let variantId: String
    }
}

extension Medusa.Path.Admin.Product {
    public func variant(_ variantId: String) -> Medusa.Path.Admin.Product.Variant { .init(contract: contract, id: id, variantId: variantId) }
}

extension Medusa.Path.Admin.Product.Variant {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminProductVariantResponse {
        try await self.contract.admin.products.variants.get(id: self.id, variantId: self.variantId, MedusaContracts3.Admin.Products.Variants.Request.GetQuery(fields: fields))
    }

    public func update(
        fields: String? = nil,
        title: String? = nil,
        sku: String? = nil,
        ean: String? = nil,
        upc: String? = nil,
        barcode: String? = nil,
        hsCode: String? = nil,
        midCode: String? = nil,
        allowBackorder: Bool? = nil,
        manageInventory: Bool? = nil,
        variantRank: Double? = nil,
        weight: Double? = nil,
        length: Double? = nil,
        height: Double? = nil,
        width: Double? = nil,
        originCountry: String? = nil,
        material: String? = nil,
        metadata: JSON? = nil,
        prices: [Medusa.AdminCreateProductVariantPrice]? = nil,
        options: JSON? = nil,
        additionalData: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminProductResponse {
        try await self.contract.admin.products.variants.update(
            id: self.id,
            variantId: self.variantId,
            MedusaContracts3.Admin.Products.Variants.Request.UpdateQuery(fields: fields),
            MedusaContracts3.Admin.Products.Variants.Request.Update(
                title: title,
                sku: sku,
                ean: ean,
                upc: upc,
                barcode: barcode,
                hsCode: hsCode,
                midCode: midCode,
                allowBackorder: allowBackorder,
                manageInventory: manageInventory,
                variantRank: variantRank,
                weight: weight,
                length: length,
                height: height,
                width: width,
                originCountry: originCountry,
                material: material,
                metadata: metadata,
                prices: prices,
                options: options,
                additionalData: additionalData
            )
        )
    }

    public func delete(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminProductVariantDeleteResponse {
        try await self.contract.admin.products.variants.delete(id: self.id, variantId: self.variantId, MedusaContracts3.Admin.Products.Variants.Request.DeleteQuery(fields: fields))
    }
}
