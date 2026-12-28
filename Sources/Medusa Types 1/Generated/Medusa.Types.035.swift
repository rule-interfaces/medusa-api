public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminCreateFulfillmentLabel: Hashable, Sendable, JSON.Coded {
        public var trackingNumber: String
        public var trackingUrl: String
        public var labelUrl: String

        public init(trackingNumber: String, trackingUrl: String, labelUrl: String) {
            self.trackingNumber = trackingNumber
            self.trackingUrl = trackingUrl
            self.labelUrl = labelUrl
        }
    }
}
