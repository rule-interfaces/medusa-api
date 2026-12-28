public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts4.Admin.PropertyLabels {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MedusaContracts4.Admin.PropertyLabels.Batch.Request.Create) async throws(Medusa.Failure) -> Medusa.AdminBatchPropertyLabelResponse
        }
    }
}

extension MedusaContracts4.Admin.PropertyLabels.Batch: HTTP.Interface {}

extension MedusaContracts4.Admin.PropertyLabels.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/property-labels/batch"
        HTTP.Body.json(MedusaContracts4.Admin.PropertyLabels.Batch.Request.Create.self)
    }
}

extension MedusaContracts4.Admin.PropertyLabels.Batch {
    public enum Request {}
}

extension MedusaContracts4.Admin.PropertyLabels.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var create: [MedusaContracts4.Admin.PropertyLabels.Batch.Request.Create.CreateValue]?
        public var update: [MedusaContracts4.Admin.PropertyLabels.Batch.Request.Create.Update]?
        public var delete: [String]?

        public init(
            create: [MedusaContracts4.Admin.PropertyLabels.Batch.Request.Create.CreateValue]? = nil,
            update: [MedusaContracts4.Admin.PropertyLabels.Batch.Request.Create.Update]? = nil,
            delete: [String]? = nil
        ) {
            self.create = create
            self.update = update
            self.delete = delete
        }
    }
}

extension MedusaContracts4.Admin.PropertyLabels.Batch.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateValue: Hashable, Sendable, JSON.Coded {
        public var entity: String
        public var property: String
        public var label: String
        public var description: String?

        public init(entity: String, property: String, label: String, description: String? = nil) {
            self.entity = entity
            self.property = property
            self.label = label
            self.description = description
        }
    }
}

extension MedusaContracts4.Admin.PropertyLabels.Batch.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var label: String?
        public var description: String?

        public init(id: String, label: String? = nil, description: String? = nil) {
            self.id = id
            self.label = label
            self.description = description
        }
    }
}
