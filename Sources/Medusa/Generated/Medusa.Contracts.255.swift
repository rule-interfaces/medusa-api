public import Medusa_Types

extension Medusa.Path.Admin.Product.Image {
    public struct Variants: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let imageId: String
    }
}

extension Medusa.Path.Admin.Product.Image {
    public var variants: Medusa.Path.Admin.Product.Image.Variants { .init(contract: contract, id: id, imageId: imageId) }
}
