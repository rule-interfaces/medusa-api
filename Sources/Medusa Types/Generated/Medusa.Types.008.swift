public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminDraftOrderPreviewResponse: Hashable, Sendable, JSON.Coded {
        public var draftOrderPreview: Medusa.AdminDraftOrderPreview

        @inline(never)
        public init(draftOrderPreview: Medusa.AdminDraftOrderPreview) {
            self.draftOrderPreview = draftOrderPreview
        }
    }
}
