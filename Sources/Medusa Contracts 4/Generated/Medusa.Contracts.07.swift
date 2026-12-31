public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts4.Admin.Promotions.TargetRules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ query: MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.CreateQuery,
                _ request: MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.Create
            ) async throws(Medusa.Failure) -> MedusaContracts4.Admin.Promotions.TargetRules.Batch.Reply.Create
        }
    }
}

extension MedusaContracts4.Admin.Promotions.TargetRules.Batch: HTTP.Interface {}

extension MedusaContracts4.Admin.Promotions.TargetRules.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/promotions"
        \.id
        "target-rules/batch"
        HTTP.Query.form(MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.Create.self)
    }
}

extension MedusaContracts4.Admin.Promotions.TargetRules.Batch {
    public enum Request {}
}

extension MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var promotionType: MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.CreateQuery.PromotionType?
        public var applicationMethodType: MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.CreateQuery.ApplicationMethodType?
        public var applicationMethodTargetType: MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.CreateQuery.ApplicationMethodTargetType?

        public init(
            promotionType: MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.CreateQuery.PromotionType? = nil,
            applicationMethodType: MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.CreateQuery.ApplicationMethodType? = nil,
            applicationMethodTargetType: MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.CreateQuery.ApplicationMethodTargetType? = nil
        ) {
            self.promotionType = promotionType
            self.applicationMethodType = applicationMethodType
            self.applicationMethodTargetType = applicationMethodTargetType
        }
    }
}

extension MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var create: [Medusa.AdminCreatePromotionRule]?
        public var update: [Medusa.AdminUpdatePromotionRule]?
        public var delete: [String]?

        public init(create: [Medusa.AdminCreatePromotionRule]? = nil, update: [Medusa.AdminUpdatePromotionRule]? = nil, delete: [String]? = nil) {
            self.create = create
            self.update = update
            self.delete = delete
        }
    }
}

extension MedusaContracts4.Admin.Promotions.TargetRules.Batch {
    public enum Reply {}
}

extension MedusaContracts4.Admin.Promotions.TargetRules.Batch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var created: [Medusa.AdminPromotionRule]
        public var updated: [Medusa.AdminPromotionRule]
        public var deleted: MedusaContracts4.Admin.Promotions.TargetRules.Batch.Reply.Create.Deleted

        public init(created: [Medusa.AdminPromotionRule], updated: [Medusa.AdminPromotionRule], deleted: MedusaContracts4.Admin.Promotions.TargetRules.Batch.Reply.Create.Deleted) {
            self.created = created
            self.updated = updated
            self.deleted = deleted
        }
    }
}

extension MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.CreateQuery.PromotionType {
    public var description: String { rawValue }
}

extension MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.CreateQuery.ApplicationMethodType {
    public var description: String { rawValue }
}

extension MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.CreateQuery.ApplicationMethodTargetType {
    public var description: String { rawValue }
}

extension MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.CreateQuery {
    public enum PromotionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
        case buyget
    }
}

extension MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.CreateQuery {
    public enum ApplicationMethodType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case percentage
    }
}

extension MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.CreateQuery {
    public enum ApplicationMethodTargetType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case items
        case shippingMethods = "shipping_methods"
        case order
    }
}

extension MedusaContracts4.Admin.Promotions.TargetRules.Batch.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deleted: Hashable, Sendable, JSON.Coded {
        public var ids: [String]
        public var object: String
        public var deleted: Bool

        public init(ids: [String], object: String, deleted: Bool) {
            self.ids = ids
            self.object = object
            self.deleted = deleted
        }
    }
}
