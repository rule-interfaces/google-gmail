public import Google_Gmail

extension Google.Gmail.API {
    public enum Laws {}
}

extension Google.Gmail.API.Laws {
    public static func reads(_ call: Google.Gmail.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Gmail.API.router)
    }
}
