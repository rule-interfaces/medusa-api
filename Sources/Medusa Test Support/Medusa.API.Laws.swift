public import Medusa

extension Medusa.API {
    public enum Laws {}
}

extension Medusa.API.Laws {
    public static func reads(_ call: Medusa.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Medusa.API.router)
    }
}
