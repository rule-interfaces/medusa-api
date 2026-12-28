public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminCampaignResponse: Hashable, Sendable, JSON.Coded {
        public var campaign: Medusa.AdminCampaign

        public init(campaign: Medusa.AdminCampaign) {
            self.campaign = campaign
        }
    }
}

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminClaimDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool

        public init(id: String, object: String, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}
