The client takes an access token, and [google-identity](https://github.com/rule-interfaces/google-identity) gives one. A person consents to the scopes through its authorization-code flow. In a Google Workspace domain that delegates to a service account, the key file of that account signs in as a user, through the product `Google Identity Service` (trait `Service`); `http` is an `HTTP.Client`, and the session asks for a new token before the old one ends, so ask it for `access()` before each use:

```swift
let account = try Google.Identity.Service.Account(file: file)
let session = Google.Identity.Service.Session(
    account,
    scope: "https://www.googleapis.com/auth/gmail.send",
    subject: "sender@example.com",
    over: Google.Identity.Tokens(over: Google.Identity.client(over: http)),
    clock: Clock.Wall { Time.Instant.realtime() }
)
let gmail = Google.Gmail.API(over: try Google.Gmail.client(access: try await session.access(), over: http))
```

`swift run --traits Generator "Google Gmail Generator" generate` writes the files in the `Generated` folders again, and `coverage` in its place lists what is missing.
