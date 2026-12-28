import Medusa_Contracts_4
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.Products {
    public struct Imports: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Products {
    public var imports: Medusa.Path.Admin.Products.Imports { .init(contract: contract) }
}

extension Medusa.Path.Admin.Products.Imports {
    public func create(fileKey: String, originalname: String, extension: String, size: Double, mimeType: String) async throws(Medusa.Failure) -> Medusa.AdminImportProductResponse {
        try await self.contract.admin.products.imports.create(
            MedusaContracts4.Admin.Products.Imports.Request.Create(fileKey: fileKey, originalname: originalname, extension: `extension`, size: size, mimeType: mimeType)
        )
    }
}
