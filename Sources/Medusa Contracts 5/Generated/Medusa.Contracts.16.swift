public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts5.Admin.Uploads {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PresignedUrls: PresignedUrls.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MedusaContracts5.Admin.Uploads.PresignedUrls.Request.Create) async throws(Medusa.Failure) -> Medusa.AdminUploadPreSignedUrlResponse
        }
    }
}

extension MedusaContracts5.Admin.Uploads.PresignedUrls: HTTP.Interface {}

extension MedusaContracts5.Admin.Uploads.PresignedUrls.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/uploads/presigned-urls"
        HTTP.Body.json(MedusaContracts5.Admin.Uploads.PresignedUrls.Request.Create.self)
    }
}

extension MedusaContracts5.Admin.Uploads.PresignedUrls {
    public enum Request {}
}

extension MedusaContracts5.Admin.Uploads.PresignedUrls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var originalname: String
        public var size: Double
        public var mimeType: String
        public var access: MedusaContracts5.Admin.Uploads.PresignedUrls.Request.Create.Access?

        public init(originalname: String, size: Double, mimeType: String, access: MedusaContracts5.Admin.Uploads.PresignedUrls.Request.Create.Access? = nil) {
            self.originalname = originalname
            self.size = size
            self.mimeType = mimeType
            self.access = access
        }
    }
}

extension MedusaContracts5.Admin.Uploads.PresignedUrls.Request.Create.Access {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "private": .`private`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .`private`: "private"
        case .other(let value): value
        }
    }
}

extension MedusaContracts5.Admin.Uploads.PresignedUrls.Request.Create {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case `private`
        case other(String)
    }
}
