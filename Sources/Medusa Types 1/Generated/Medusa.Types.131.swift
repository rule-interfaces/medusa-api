public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminUploadPreSignedUrlResponse: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var filename: String
        public var originalname: String
        public var mimeType: String
        public var `extension`: String
        public var size: Double

        public init(url: String, filename: String, originalname: String, mimeType: String, extension: String, size: Double) {
            self.url = url
            self.filename = filename
            self.originalname = originalname
            self.mimeType = mimeType
            self.`extension` = `extension`
            self.size = size
        }
    }
}
