public import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.Uploads {
    public struct PresignedUrls: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Uploads {
    public var presignedUrls: Medusa.Path.Admin.Uploads.PresignedUrls { .init(contract: contract) }
}

extension Medusa.Path.Admin.Uploads.PresignedUrls {
    public func create(
        originalname: String,
        size: Double,
        mimeType: String,
        access: MedusaContracts5.Admin.Uploads.PresignedUrls.Request.Create.Access? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminUploadPreSignedUrlResponse {
        try await self.contract.admin.uploads.presignedUrls.create(
            MedusaContracts5.Admin.Uploads.PresignedUrls.Request.Create(originalname: originalname, size: size, mimeType: mimeType, access: access)
        )
    }
}
