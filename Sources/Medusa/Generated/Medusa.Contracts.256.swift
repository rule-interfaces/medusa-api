import Medusa_Contracts_4
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.Product.Image.Variants {
    public struct Batch: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let imageId: String
    }
}

extension Medusa.Path.Admin.Product.Image.Variants {
    public var batch: Medusa.Path.Admin.Product.Image.Variants.Batch { .init(contract: contract, id: id, imageId: imageId) }
}

extension Medusa.Path.Admin.Product.Image.Variants.Batch {
    public func create(add: [String]? = nil, remove: [String]? = nil) async throws(Medusa.Failure) -> Medusa.AdminBatchImageVariantResponse {
        try await self.contract.admin.products.images.variants.batch.create(
            id: self.id,
            imageId: self.imageId,
            MedusaContracts4.Admin.Products.Images.Variants.Batch.Request.Create(add: add, remove: remove)
        )
    }
}
