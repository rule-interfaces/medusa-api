public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types

extension MedusaContracts2.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FeatureFlags: FeatureFlags.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Medusa.Failure) -> MedusaContracts2.Admin.FeatureFlags.Reply.Get
        }
    }
}

extension MedusaContracts2.Admin.FeatureFlags: HTTP.Interface {}

extension MedusaContracts2.Admin.FeatureFlags.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/feature-flags"
    }
}

extension MedusaContracts2.Admin.FeatureFlags {
    public enum Reply {}
}

extension MedusaContracts2.Admin.FeatureFlags.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var featureFlags: JSON

        public init(featureFlags: JSON) {
            self.featureFlags = featureFlags
        }
    }
}
