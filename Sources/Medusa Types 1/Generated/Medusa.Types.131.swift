public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminFileListResponse: Hashable, Sendable, JSON.Coded {
        public var files: [Medusa.AdminFile]

        public init(files: [Medusa.AdminFile]) {
            self.files = files
        }
    }
}
