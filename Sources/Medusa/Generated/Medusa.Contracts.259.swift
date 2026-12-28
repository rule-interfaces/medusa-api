public import Medusa_Types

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
