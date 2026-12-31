public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminFileResponse: Hashable, Sendable, JSON.Coded {
        public var file: Medusa.AdminFile

        public init(file: Medusa.AdminFile) {
            self.file = file
        }
    }
}
