public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_2

extension MedusaContracts2.Admin.DraftOrders.Edit {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Promotions: Promotions.Interface, Sendable {
        public protocol Interface {
            func create(id: String, _ request: MedusaContracts2.Admin.DraftOrders.Edit.Promotions.Request.Create) async throws(Medusa.Failure) -> Medusa.AdminDraftOrderPreviewResponse
            func delete(id: String, _ request: MedusaContracts2.Admin.DraftOrders.Edit.Promotions.Request.Delete) async throws(Medusa.Failure) -> Medusa.AdminDraftOrderPreviewResponse
        }
    }
}

extension MedusaContracts2.Admin.DraftOrders.Edit.Promotions: HTTP.Interface {}

extension MedusaContracts2.Admin.DraftOrders.Edit.Promotions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/draft-orders"
        \.id
        "edit/promotions"
        HTTP.Body.json(MedusaContracts2.Admin.DraftOrders.Edit.Promotions.Request.Create.self)
    }
}

extension MedusaContracts2.Admin.DraftOrders.Edit.Promotions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/draft-orders"
        \.id
        "edit/promotions"
        HTTP.Body.json(MedusaContracts2.Admin.DraftOrders.Edit.Promotions.Request.Delete.self)
    }
}

extension MedusaContracts2.Admin.DraftOrders.Edit.Promotions {
    public enum Request {}
}

extension MedusaContracts2.Admin.DraftOrders.Edit.Promotions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var promoCodes: [String]

        public init(promoCodes: [String]) {
            self.promoCodes = promoCodes
        }
    }
}

extension MedusaContracts2.Admin.DraftOrders.Edit.Promotions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var promoCodes: [String]

        public init(promoCodes: [String]) {
            self.promoCodes = promoCodes
        }
    }
}
