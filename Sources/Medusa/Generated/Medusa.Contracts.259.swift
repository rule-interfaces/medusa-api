import Medusa_Contracts_3
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.Product.Variant.Images {
    public struct Batch: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let variantId: String
    }
}

extension Medusa.Path.Admin.Product.Variant.Images {
    public var batch: Medusa.Path.Admin.Product.Variant.Images.Batch { .init(contract: contract, id: id, variantId: variantId) }
}

extension Medusa.Path.Admin.Product.Variant.Images.Batch {
    public func create(add: [String]? = nil, remove: [String]? = nil) async throws(Medusa.Failure) -> Medusa.AdminBatchVariantImagesResponse {
        try await self.contract.admin.products.variants.images.batch.create(
            id: self.id,
            variantId: self.variantId,
            MedusaContracts3.Admin.Products.Variants.Images.Batch.Request.Create(add: add, remove: remove)
        )
    }
}
