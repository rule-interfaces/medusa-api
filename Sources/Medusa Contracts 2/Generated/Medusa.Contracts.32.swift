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
public import Medusa_Types_2

extension MedusaContracts2.Admin.FulfillmentSets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServiceZones: ServiceZones.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ query: MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.CreateQuery,
                _ request: MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminFulfillmentSetResponse
            func get(id: String, zoneId: String, _ query: MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.GetQuery) async throws(Medusa.Failure) -> Medusa.AdminServiceZoneResponse
            func update(
                id: String,
                zoneId: String,
                _ query: MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.UpdateQuery,
                _ request: MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update
            ) async throws(Medusa.Failure) -> Medusa.AdminFulfillmentSetResponse
            func delete(id: String, zoneId: String) async throws(Medusa.Failure) -> Medusa.AdminServiceZoneDeleteResponse
        }
    }
}

extension MedusaContracts2.Admin.FulfillmentSets.ServiceZones: HTTP.Interface {}

extension MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/fulfillment-sets"
        \.id
        "service-zones"
        HTTP.Query.form(MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create.self)
    }
}

extension MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/fulfillment-sets"
        \.id
        "service-zones"
        \.zoneId
        HTTP.Query.form(MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.GetQuery.self)
    }
}

extension MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/fulfillment-sets"
        \.id
        "service-zones"
        \.zoneId
        HTTP.Query.form(MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.UpdateQuery.self)
        HTTP.Body.json(MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update.self)
    }
}

extension MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/fulfillment-sets"
        \.id
        "service-zones"
        \.zoneId
    }
}

extension MedusaContracts2.Admin.FulfillmentSets.ServiceZones {
    public enum Request {}
}

extension MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var geoZones: [MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create.GeoZones]

        public init(name: String, geoZones: [MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create.GeoZones]) {
            self.name = name
            self.geoZones = geoZones
        }
    }
}

extension MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var geoZones: [MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update.GeoZones]?

        public init(name: String? = nil, geoZones: [MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update.GeoZones]? = nil) {
            self.name = name
            self.geoZones = geoZones
        }
    }
}

extension MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create.GeoZones {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["metadata", "country_code", "type", "province_code", "city", "postal_expression"]) {
                    return .postalExpression(try MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create.GeoZones.PostalExpression.coder.parse(json: json))
                }
                if json.isObject && Medusa.has(json, ["metadata", "country_code", "type", "province_code", "city"]) {
                    return .object3(try MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create.GeoZones.Object3.coder.parse(json: json))
                }
                if json.isObject && Medusa.has(json, ["metadata", "country_code", "type", "province_code"]) {
                    return .object2(try MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create.GeoZones.Object2.coder.parse(json: json))
                }
                if json.isObject && Medusa.has(json, ["metadata", "country_code", "type"]) {
                    return .object(try MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create.GeoZones.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create.GeoZones.Object.coder.json(value)
                case .object2(let value): try MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create.GeoZones.Object2.coder.json(value)
                case .object3(let value): try MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create.GeoZones.Object3.coder.json(value)
                case .postalExpression(let value): try MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create.GeoZones.PostalExpression.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create.GeoZones {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var metadata: JSON
        public var countryCode: String
        public var type: String

        public init(metadata: JSON, countryCode: String, type: String) {
            self.metadata = metadata
            self.countryCode = countryCode
            self.type = type
        }
    }
}

extension MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create.GeoZones {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var metadata: JSON
        public var countryCode: String
        public var type: String
        public var provinceCode: String

        public init(metadata: JSON, countryCode: String, type: String, provinceCode: String) {
            self.metadata = metadata
            self.countryCode = countryCode
            self.type = type
            self.provinceCode = provinceCode
        }
    }
}

extension MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create.GeoZones {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object3: Hashable, Sendable, JSON.Coded {
        public var metadata: JSON
        public var countryCode: String
        public var type: String
        public var provinceCode: String
        public var city: String

        public init(metadata: JSON, countryCode: String, type: String, provinceCode: String, city: String) {
            self.metadata = metadata
            self.countryCode = countryCode
            self.type = type
            self.provinceCode = provinceCode
            self.city = city
        }
    }
}

extension MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create.GeoZones {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostalExpression: Hashable, Sendable, JSON.Coded {
        public var metadata: JSON
        public var countryCode: String
        public var type: String
        public var provinceCode: String
        public var city: String
        public var postalExpression: JSON

        public init(metadata: JSON, countryCode: String, type: String, provinceCode: String, city: String, postalExpression: JSON) {
            self.metadata = metadata
            self.countryCode = countryCode
            self.type = type
            self.provinceCode = provinceCode
            self.city = city
            self.postalExpression = postalExpression
        }
    }
}

extension MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create {
    public enum GeoZones: Hashable, Sendable, JSON.Coded {
        indirect case object(MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create.GeoZones.Object)
        indirect case object2(MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create.GeoZones.Object2)
        indirect case object3(MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create.GeoZones.Object3)
        indirect case postalExpression(MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create.GeoZones.PostalExpression)
        case other(JSON)
    }
}

extension MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update.GeoZones {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["type", "metadata", "city", "country_code", "province_code", "postal_expression"]) {
                    return .postalExpression(try MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update.GeoZones.PostalExpression.coder.parse(json: json))
                }
                if json.isObject && Medusa.has(json, ["type", "metadata", "city", "country_code", "province_code"]) {
                    return .object3(try MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update.GeoZones.Object3.coder.parse(json: json))
                }
                if json.isObject && Medusa.has(json, ["type", "metadata", "country_code", "province_code"]) {
                    return .object2(try MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update.GeoZones.Object2.coder.parse(json: json))
                }
                if json.isObject && Medusa.has(json, ["type", "metadata", "country_code"]) {
                    return .object(try MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update.GeoZones.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update.GeoZones.Object.coder.json(value)
                case .object2(let value): try MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update.GeoZones.Object2.coder.json(value)
                case .object3(let value): try MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update.GeoZones.Object3.coder.json(value)
                case .postalExpression(let value): try MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update.GeoZones.PostalExpression.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update.GeoZones {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var metadata: JSON
        public var countryCode: String
        public var id: String?

        public init(type: String, metadata: JSON, countryCode: String, id: String? = nil) {
            self.type = type
            self.metadata = metadata
            self.countryCode = countryCode
            self.id = id
        }
    }
}

extension MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update.GeoZones {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var metadata: JSON
        public var countryCode: String
        public var provinceCode: String
        public var id: String?

        public init(type: String, metadata: JSON, countryCode: String, provinceCode: String, id: String? = nil) {
            self.type = type
            self.metadata = metadata
            self.countryCode = countryCode
            self.provinceCode = provinceCode
            self.id = id
        }
    }
}

extension MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update.GeoZones {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object3: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var metadata: JSON
        public var city: String
        public var countryCode: String
        public var provinceCode: String
        public var id: String?

        public init(type: String, metadata: JSON, city: String, countryCode: String, provinceCode: String, id: String? = nil) {
            self.type = type
            self.metadata = metadata
            self.city = city
            self.countryCode = countryCode
            self.provinceCode = provinceCode
            self.id = id
        }
    }
}

extension MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update.GeoZones {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostalExpression: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var metadata: JSON
        public var city: String
        public var countryCode: String
        public var provinceCode: String
        public var postalExpression: JSON
        public var id: String?

        public init(type: String, metadata: JSON, city: String, countryCode: String, provinceCode: String, postalExpression: JSON, id: String? = nil) {
            self.type = type
            self.metadata = metadata
            self.city = city
            self.countryCode = countryCode
            self.provinceCode = provinceCode
            self.postalExpression = postalExpression
            self.id = id
        }
    }
}

extension MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update {
    public enum GeoZones: Hashable, Sendable, JSON.Coded {
        indirect case object(MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update.GeoZones.Object)
        indirect case object2(MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update.GeoZones.Object2)
        indirect case object3(MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update.GeoZones.Object3)
        indirect case postalExpression(MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update.GeoZones.PostalExpression)
        case other(JSON)
    }
}
