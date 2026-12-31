public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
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

extension MedusaContracts1.Admin.Customers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery,
                _ request: MedusaContracts1.Admin.Customers.Export.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminExportCustomerResponse
        }
    }
}

extension MedusaContracts1.Admin.Customers.Export: HTTP.Interface {}

extension MedusaContracts1.Admin.Customers.Export.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/customers/export"
        HTTP.Query.form(MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts1.Admin.Customers.Export.Request.Create.self)
    }
}

extension MedusaContracts1.Admin.Customers.Export {
    public enum Request {}
}

extension MedusaContracts1.Admin.Customers.Export.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var groups: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Groups?
        public var hasAccount: Bool?
        public var q: String?
        public var id: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Id?
        public var email: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Email?
        public var companyName: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CompanyName?
        public var firstName: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.FirstName?
        public var lastName: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.LastName?
        public var createdBy: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedBy?
        public var createdAt: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedAt?
        public var updatedAt: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.UpdatedAt?
        public var deletedAt: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.DeletedAt?
        public var limit: Double?
        public var offset: Double?
        public var order: String?
        public var withDeleted: Bool?
        public var fields: String?
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        public var phone: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Phone?

        @inline(never)
        public init(
            groups: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Groups? = nil,
            hasAccount: Bool? = nil,
            q: String? = nil,
            id: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Id? = nil,
            email: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Email? = nil,
            companyName: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CompanyName? = nil,
            firstName: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.FirstName? = nil,
            lastName: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.LastName? = nil,
            createdBy: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedBy? = nil,
            createdAt: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedAt? = nil,
            updatedAt: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.UpdatedAt? = nil,
            deletedAt: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.DeletedAt? = nil,
            limit: Double? = nil,
            offset: Double? = nil,
            order: String? = nil,
            withDeleted: Bool? = nil,
            fields: String? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            phone: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Phone? = nil
        ) {
            self.groups = groups
            self.hasAccount = hasAccount
            self.q = q
            self.id = id
            self.email = email
            self.companyName = companyName
            self.firstName = firstName
            self.lastName = lastName
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.limit = limit
            self.offset = offset
            self.order = order
            self.withDeleted = withDeleted
            self.fields = fields
            self.and = and
            self.or = or
            self.phone = phone
        }
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var format: MedusaContracts1.Admin.Customers.Export.Request.Create.Format?
        public var batchSize: MedusaContracts1.Admin.Customers.Export.Request.Create.BatchSize?

        public init(format: MedusaContracts1.Admin.Customers.Export.Request.Create.Format? = nil, batchSize: MedusaContracts1.Admin.Customers.Export.Request.Create.BatchSize? = nil) {
            self.format = format
            self.batchSize = batchSize
        }
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Groups {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Medusa.CustomerGroupInCustomerFiltersForm.fields, node) { return .customerGroupInCustomerFilters(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .customerGroupInCustomerFilters(let value): try Medusa.CustomerGroupInCustomerFiltersForm.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Id.IdValue.Eq {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Id.IdValue.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .not(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .not(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Id.IdValue {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Id.IdValue {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case not([String: String])
        case list([String])
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Id {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Id.IdValue.fields, node) { return .id(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .id(let value): try MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Id.IdValue.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Id {
    @Form(keys: .snake, arrays: .repeated)
    public struct IdValue: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Id.IdValue.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Id.IdValue.Not?
        @Named("$gt")
        public var gt: String?
        @Named("$gte")
        public var gte: String?
        @Named("$lt")
        public var lt: String?
        @Named("$lte")
        public var lte: String?
        @Named("$like")
        public var like: String?
        @Named("$re")
        public var re: String?
        @Named("$ilike")
        public var ilike: String?
        @Named("$fulltext")
        public var fulltext: String?
        @Named("$overlap")
        public var overlap: [String]?
        @Named("$contains")
        public var contains: [String]?
        @Named("$contained")
        public var contained: [String]?
        @Named("$exists")
        public var exists: Bool?

        public init(
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            eq: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Id.IdValue.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Id.IdValue.Not? = nil,
            gt: String? = nil,
            gte: String? = nil,
            lt: String? = nil,
            lte: String? = nil,
            like: String? = nil,
            re: String? = nil,
            ilike: String? = nil,
            fulltext: String? = nil,
            overlap: [String]? = nil,
            contains: [String]? = nil,
            contained: [String]? = nil,
            exists: Bool? = nil
        ) {
            self.and = and
            self.or = or
            self.eq = eq
            self.ne = ne
            self.`in` = `in`
            self.nin = nin
            self.not = not
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
            self.like = like
            self.re = re
            self.ilike = ilike
            self.fulltext = fulltext
            self.overlap = overlap
            self.contains = contains
            self.contained = contained
            self.exists = exists
        }
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Email.EmailValue.Eq {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Email.EmailValue.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .not(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .not(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Email.EmailValue {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Email.EmailValue {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case not([String: String])
        case list([String])
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Email {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Coder::Coder.Text<Email::Email.Address>.fields, node) { return .text(value) }
                if let value = Medusa.read(Form.Repeated(Coder::Coder.Text<Email::Email.Address>.fields), node) { return .list(value) }
                if let value = Medusa.read(MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Email.EmailValue.fields, node) { return .email(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .text(let value): try Coder::Coder.Text<Email::Email.Address>.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(Coder::Coder.Text<Email::Email.Address>.fields).serialize(value, into: &node)
                case .email(let value): try MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Email.EmailValue.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Email {
    @Form(keys: .snake, arrays: .repeated)
    public struct EmailValue: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Email.EmailValue.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Email.EmailValue.Not?
        @Named("$gt")
        public var gt: String?
        @Named("$gte")
        public var gte: String?
        @Named("$lt")
        public var lt: String?
        @Named("$lte")
        public var lte: String?
        @Named("$like")
        public var like: String?
        @Named("$re")
        public var re: String?
        @Named("$ilike")
        public var ilike: String?
        @Named("$fulltext")
        public var fulltext: String?
        @Named("$overlap")
        public var overlap: [String]?
        @Named("$contains")
        public var contains: [String]?
        @Named("$contained")
        public var contained: [String]?
        @Named("$exists")
        public var exists: Bool?

        public init(
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            eq: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Email.EmailValue.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Email.EmailValue.Not? = nil,
            gt: String? = nil,
            gte: String? = nil,
            lt: String? = nil,
            lte: String? = nil,
            like: String? = nil,
            re: String? = nil,
            ilike: String? = nil,
            fulltext: String? = nil,
            overlap: [String]? = nil,
            contains: [String]? = nil,
            contained: [String]? = nil,
            exists: Bool? = nil
        ) {
            self.and = and
            self.or = or
            self.eq = eq
            self.ne = ne
            self.`in` = `in`
            self.nin = nin
            self.not = not
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
            self.like = like
            self.re = re
            self.ilike = ilike
            self.fulltext = fulltext
            self.overlap = overlap
            self.contains = contains
            self.contained = contained
            self.exists = exists
        }
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CompanyName.CompanyNameValue.Eq {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CompanyName.CompanyNameValue.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .not(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .not(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CompanyName.CompanyNameValue {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CompanyName.CompanyNameValue {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case not([String: String])
        case list([String])
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CompanyName {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CompanyName.CompanyNameValue.fields, node) { return .companyName(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .companyName(let value): try MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CompanyName.CompanyNameValue.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CompanyName {
    @Form(keys: .snake, arrays: .repeated)
    public struct CompanyNameValue: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CompanyName.CompanyNameValue.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CompanyName.CompanyNameValue.Not?
        @Named("$gt")
        public var gt: String?
        @Named("$gte")
        public var gte: String?
        @Named("$lt")
        public var lt: String?
        @Named("$lte")
        public var lte: String?
        @Named("$like")
        public var like: String?
        @Named("$re")
        public var re: String?
        @Named("$ilike")
        public var ilike: String?
        @Named("$fulltext")
        public var fulltext: String?
        @Named("$overlap")
        public var overlap: [String]?
        @Named("$contains")
        public var contains: [String]?
        @Named("$contained")
        public var contained: [String]?
        @Named("$exists")
        public var exists: Bool?

        public init(
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            eq: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CompanyName.CompanyNameValue.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CompanyName.CompanyNameValue.Not? = nil,
            gt: String? = nil,
            gte: String? = nil,
            lt: String? = nil,
            lte: String? = nil,
            like: String? = nil,
            re: String? = nil,
            ilike: String? = nil,
            fulltext: String? = nil,
            overlap: [String]? = nil,
            contains: [String]? = nil,
            contained: [String]? = nil,
            exists: Bool? = nil
        ) {
            self.and = and
            self.or = or
            self.eq = eq
            self.ne = ne
            self.`in` = `in`
            self.nin = nin
            self.not = not
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
            self.like = like
            self.re = re
            self.ilike = ilike
            self.fulltext = fulltext
            self.overlap = overlap
            self.contains = contains
            self.contained = contained
            self.exists = exists
        }
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.FirstName.FirstNameValue.Eq {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.FirstName.FirstNameValue.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .not(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .not(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.FirstName.FirstNameValue {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.FirstName.FirstNameValue {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case not([String: String])
        case list([String])
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.FirstName {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.FirstName.FirstNameValue.fields, node) { return .firstName(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .firstName(let value): try MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.FirstName.FirstNameValue.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.FirstName {
    @Form(keys: .snake, arrays: .repeated)
    public struct FirstNameValue: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.FirstName.FirstNameValue.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.FirstName.FirstNameValue.Not?
        @Named("$gt")
        public var gt: String?
        @Named("$gte")
        public var gte: String?
        @Named("$lt")
        public var lt: String?
        @Named("$lte")
        public var lte: String?
        @Named("$like")
        public var like: String?
        @Named("$re")
        public var re: String?
        @Named("$ilike")
        public var ilike: String?
        @Named("$fulltext")
        public var fulltext: String?
        @Named("$overlap")
        public var overlap: [String]?
        @Named("$contains")
        public var contains: [String]?
        @Named("$contained")
        public var contained: [String]?
        @Named("$exists")
        public var exists: Bool?

        public init(
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            eq: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.FirstName.FirstNameValue.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.FirstName.FirstNameValue.Not? = nil,
            gt: String? = nil,
            gte: String? = nil,
            lt: String? = nil,
            lte: String? = nil,
            like: String? = nil,
            re: String? = nil,
            ilike: String? = nil,
            fulltext: String? = nil,
            overlap: [String]? = nil,
            contains: [String]? = nil,
            contained: [String]? = nil,
            exists: Bool? = nil
        ) {
            self.and = and
            self.or = or
            self.eq = eq
            self.ne = ne
            self.`in` = `in`
            self.nin = nin
            self.not = not
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
            self.like = like
            self.re = re
            self.ilike = ilike
            self.fulltext = fulltext
            self.overlap = overlap
            self.contains = contains
            self.contained = contained
            self.exists = exists
        }
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.LastName.LastNameValue.Eq {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.LastName.LastNameValue.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .not(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .not(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.LastName.LastNameValue {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.LastName.LastNameValue {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case not([String: String])
        case list([String])
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.LastName {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.LastName.LastNameValue.fields, node) { return .lastName(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .lastName(let value): try MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.LastName.LastNameValue.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.LastName {
    @Form(keys: .snake, arrays: .repeated)
    public struct LastNameValue: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.LastName.LastNameValue.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.LastName.LastNameValue.Not?
        @Named("$gt")
        public var gt: String?
        @Named("$gte")
        public var gte: String?
        @Named("$lt")
        public var lt: String?
        @Named("$lte")
        public var lte: String?
        @Named("$like")
        public var like: String?
        @Named("$re")
        public var re: String?
        @Named("$ilike")
        public var ilike: String?
        @Named("$fulltext")
        public var fulltext: String?
        @Named("$overlap")
        public var overlap: [String]?
        @Named("$contains")
        public var contains: [String]?
        @Named("$contained")
        public var contained: [String]?
        @Named("$exists")
        public var exists: Bool?

        public init(
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            eq: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.LastName.LastNameValue.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.LastName.LastNameValue.Not? = nil,
            gt: String? = nil,
            gte: String? = nil,
            lt: String? = nil,
            lte: String? = nil,
            like: String? = nil,
            re: String? = nil,
            ilike: String? = nil,
            fulltext: String? = nil,
            overlap: [String]? = nil,
            contains: [String]? = nil,
            contained: [String]? = nil,
            exists: Bool? = nil
        ) {
            self.and = and
            self.or = or
            self.eq = eq
            self.ne = ne
            self.`in` = `in`
            self.nin = nin
            self.not = not
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
            self.like = like
            self.re = re
            self.ilike = ilike
            self.fulltext = fulltext
            self.overlap = overlap
            self.contains = contains
            self.contained = contained
            self.exists = exists
        }
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedBy.CreatedByValue.Eq {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedBy.CreatedByValue.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .not(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .not(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedBy.CreatedByValue {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedBy.CreatedByValue {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case not([String: String])
        case list([String])
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedBy {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedBy.CreatedByValue.fields, node) { return .createdBy(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .createdBy(let value): try MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedBy.CreatedByValue.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedBy {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreatedByValue: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedBy.CreatedByValue.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedBy.CreatedByValue.Not?
        @Named("$gt")
        public var gt: String?
        @Named("$gte")
        public var gte: String?
        @Named("$lt")
        public var lt: String?
        @Named("$lte")
        public var lte: String?
        @Named("$like")
        public var like: String?
        @Named("$re")
        public var re: String?
        @Named("$ilike")
        public var ilike: String?
        @Named("$fulltext")
        public var fulltext: String?
        @Named("$overlap")
        public var overlap: [String]?
        @Named("$contains")
        public var contains: [String]?
        @Named("$contained")
        public var contained: [String]?
        @Named("$exists")
        public var exists: Bool?

        public init(
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            eq: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedBy.CreatedByValue.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedBy.CreatedByValue.Not? = nil,
            gt: String? = nil,
            gte: String? = nil,
            lt: String? = nil,
            lte: String? = nil,
            like: String? = nil,
            re: String? = nil,
            ilike: String? = nil,
            fulltext: String? = nil,
            overlap: [String]? = nil,
            contains: [String]? = nil,
            contained: [String]? = nil,
            exists: Bool? = nil
        ) {
            self.and = and
            self.or = or
            self.eq = eq
            self.ne = ne
            self.`in` = `in`
            self.nin = nin
            self.not = not
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
            self.like = like
            self.re = re
            self.ilike = ilike
            self.fulltext = fulltext
            self.overlap = overlap
            self.contains = contains
            self.contained = contained
            self.exists = exists
        }
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedAt.Eq {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedAt.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .not(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .not(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case not([String: String])
        case list([String])
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.UpdatedAt.Eq {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.UpdatedAt.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .not(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .not(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.UpdatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.UpdatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case not([String: String])
        case list([String])
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.DeletedAt.Eq {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.DeletedAt.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .not(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .not(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.DeletedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.DeletedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case not([String: String])
        case list([String])
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Phone.PhoneValue.Eq {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Phone.PhoneValue.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .not(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .not(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Phone.PhoneValue {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Phone.PhoneValue {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case not([String: String])
        case list([String])
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Phone {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Phone.PhoneValue.fields, node) { return .phone(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .phone(let value): try MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Phone.PhoneValue.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Phone {
    @Form(keys: .snake, arrays: .repeated)
    public struct PhoneValue: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Phone.PhoneValue.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Phone.PhoneValue.Not?
        @Named("$gt")
        public var gt: String?
        @Named("$gte")
        public var gte: String?
        @Named("$lt")
        public var lt: String?
        @Named("$lte")
        public var lte: String?
        @Named("$like")
        public var like: String?
        @Named("$re")
        public var re: String?
        @Named("$ilike")
        public var ilike: String?
        @Named("$fulltext")
        public var fulltext: String?
        @Named("$overlap")
        public var overlap: [String]?
        @Named("$contains")
        public var contains: [String]?
        @Named("$contained")
        public var contained: [String]?
        @Named("$exists")
        public var exists: Bool?

        public init(
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            eq: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Phone.PhoneValue.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Phone.PhoneValue.Not? = nil,
            gt: String? = nil,
            gte: String? = nil,
            lt: String? = nil,
            lte: String? = nil,
            like: String? = nil,
            re: String? = nil,
            ilike: String? = nil,
            fulltext: String? = nil,
            overlap: [String]? = nil,
            contains: [String]? = nil,
            contained: [String]? = nil,
            exists: Bool? = nil
        ) {
            self.and = and
            self.or = or
            self.eq = eq
            self.ne = ne
            self.`in` = `in`
            self.nin = nin
            self.not = not
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
            self.like = like
            self.re = re
            self.ilike = ilike
            self.fulltext = fulltext
            self.overlap = overlap
            self.contains = contains
            self.contained = contained
            self.exists = exists
        }
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery {
    public indirect enum Groups: Hashable, Sendable, Form.Coded {
        case text(String)
        case customerGroupInCustomerFilters(Medusa.CustomerGroupInCustomerFiltersForm)
        case list([String])
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
        case id(MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Id.IdValue)
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery {
    public indirect enum Email: Hashable, Sendable, Form.Coded {
        case text(Coder::Coder.Text<Email::Email.Address>)
        case list([Coder::Coder.Text<Email::Email.Address>])
        case email(MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Email.EmailValue)
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery {
    public indirect enum CompanyName: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
        case companyName(MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CompanyName.CompanyNameValue)
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery {
    public indirect enum FirstName: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
        case firstName(MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.FirstName.FirstNameValue)
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery {
    public indirect enum LastName: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
        case lastName(MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.LastName.LastNameValue)
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery {
    public indirect enum CreatedBy: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
        case createdBy(MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedBy.CreatedByValue)
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedAt.Not?
        @Named("$gt")
        public var gt: String?
        @Named("$gte")
        public var gte: String?
        @Named("$lt")
        public var lt: String?
        @Named("$lte")
        public var lte: String?
        @Named("$like")
        public var like: String?
        @Named("$re")
        public var re: String?
        @Named("$ilike")
        public var ilike: String?
        @Named("$fulltext")
        public var fulltext: String?
        @Named("$overlap")
        public var overlap: [String]?
        @Named("$contains")
        public var contains: [String]?
        @Named("$contained")
        public var contained: [String]?
        @Named("$exists")
        public var exists: Bool?

        public init(
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            eq: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedAt.Not? = nil,
            gt: String? = nil,
            gte: String? = nil,
            lt: String? = nil,
            lte: String? = nil,
            like: String? = nil,
            re: String? = nil,
            ilike: String? = nil,
            fulltext: String? = nil,
            overlap: [String]? = nil,
            contains: [String]? = nil,
            contained: [String]? = nil,
            exists: Bool? = nil
        ) {
            self.and = and
            self.or = or
            self.eq = eq
            self.ne = ne
            self.`in` = `in`
            self.nin = nin
            self.not = not
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
            self.like = like
            self.re = re
            self.ilike = ilike
            self.fulltext = fulltext
            self.overlap = overlap
            self.contains = contains
            self.contained = contained
            self.exists = exists
        }
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.UpdatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.UpdatedAt.Not?
        @Named("$gt")
        public var gt: String?
        @Named("$gte")
        public var gte: String?
        @Named("$lt")
        public var lt: String?
        @Named("$lte")
        public var lte: String?
        @Named("$like")
        public var like: String?
        @Named("$re")
        public var re: String?
        @Named("$ilike")
        public var ilike: String?
        @Named("$fulltext")
        public var fulltext: String?
        @Named("$overlap")
        public var overlap: [String]?
        @Named("$contains")
        public var contains: [String]?
        @Named("$contained")
        public var contained: [String]?
        @Named("$exists")
        public var exists: Bool?

        public init(
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            eq: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.UpdatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.UpdatedAt.Not? = nil,
            gt: String? = nil,
            gte: String? = nil,
            lt: String? = nil,
            lte: String? = nil,
            like: String? = nil,
            re: String? = nil,
            ilike: String? = nil,
            fulltext: String? = nil,
            overlap: [String]? = nil,
            contains: [String]? = nil,
            contained: [String]? = nil,
            exists: Bool? = nil
        ) {
            self.and = and
            self.or = or
            self.eq = eq
            self.ne = ne
            self.`in` = `in`
            self.nin = nin
            self.not = not
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
            self.like = like
            self.re = re
            self.ilike = ilike
            self.fulltext = fulltext
            self.overlap = overlap
            self.contains = contains
            self.contained = contained
            self.exists = exists
        }
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeletedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.DeletedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.DeletedAt.Not?
        @Named("$gt")
        public var gt: String?
        @Named("$gte")
        public var gte: String?
        @Named("$lt")
        public var lt: String?
        @Named("$lte")
        public var lte: String?
        @Named("$like")
        public var like: String?
        @Named("$re")
        public var re: String?
        @Named("$ilike")
        public var ilike: String?
        @Named("$fulltext")
        public var fulltext: String?
        @Named("$overlap")
        public var overlap: [String]?
        @Named("$contains")
        public var contains: [String]?
        @Named("$contained")
        public var contained: [String]?
        @Named("$exists")
        public var exists: Bool?

        public init(
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            eq: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.DeletedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.DeletedAt.Not? = nil,
            gt: String? = nil,
            gte: String? = nil,
            lt: String? = nil,
            lte: String? = nil,
            like: String? = nil,
            re: String? = nil,
            ilike: String? = nil,
            fulltext: String? = nil,
            overlap: [String]? = nil,
            contains: [String]? = nil,
            contained: [String]? = nil,
            exists: Bool? = nil
        ) {
            self.and = and
            self.or = or
            self.eq = eq
            self.ne = ne
            self.`in` = `in`
            self.nin = nin
            self.not = not
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
            self.like = like
            self.re = re
            self.ilike = ilike
            self.fulltext = fulltext
            self.overlap = overlap
            self.contains = contains
            self.contained = contained
            self.exists = exists
        }
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.CreateQuery {
    public indirect enum Phone: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
        case phone(MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Phone.PhoneValue)
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.Create.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "csv": .csv
            case "json": .json
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .csv: "csv"
        case .json: "json"
        case .other(let value): value
        }
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.Create.BatchSize {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.Create {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case csv
        case json
        case other(String)
    }
}

extension MedusaContracts1.Admin.Customers.Export.Request.Create {
    public enum BatchSize: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}
