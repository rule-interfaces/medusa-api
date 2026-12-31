public import Medusa_Contracts_3

extension Medusa.Path.Admin.Product.Variant {
    public struct Images: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let variantId: String
    }
}

extension Medusa.Path.Admin.Product.Variant {
    public var images: Medusa.Path.Admin.Product.Variant.Images { .init(contract: contract, id: id, variantId: variantId) }
}

extension Medusa.Path.Admin.Product.Variant.Images {
    public func get(
        limit: Double? = nil,
        offset: Double? = nil,
        order: String? = nil,
        withDeleted: Bool? = nil,
        fields: String? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts3.Admin.Products.Variants.Images.Reply.Get {
        try await self.contract.admin.products.variants.images.get(
            id: self.id,
            variantId: self.variantId,
            MedusaContracts3.Admin.Products.Variants.Images.Request.GetQuery(limit: limit, offset: offset, order: order, withDeleted: withDeleted, fields: fields)
        )
    }
}
