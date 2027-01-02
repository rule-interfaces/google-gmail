# google-gmail

An unofficial interface for the Google API. Not affiliated with or endorsed by Google.

The whole Gmail API: messages, drafts, labels, threads and settings, as one typed interface.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/google-gmail", branch: "main")`
- `.product(name: "Google Gmail", package: "google-gmail")`
- `.product(name: "Google Gmail HTTP Client", package: "google-gmail")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Google Gmail Test Support", package: "google-gmail")`

## Start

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

## Products

- `Google Gmail` (library)
- `Google Gmail HTTP Client` (library)
- `Google Gmail Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `GoogleGmailContracts.API.Resumable.Users.Drafts.Create`

- `send(url:_:_:)`: `PUT`, route not read

### `GoogleGmailContracts.API.Resumable.Users.Drafts.Send`

- `send(url:_:_:)`: `PUT`, route not read

### `GoogleGmailContracts.API.Resumable.Users.Drafts.Update`

- `send(url:_:_:)`: `PUT`, route not read

### `GoogleGmailContracts.API.Resumable.Users.Messages.Import`

- `send(url:_:_:)`: `PUT`, route not read

### `GoogleGmailContracts.API.Resumable.Users.Messages.Send`

- `callAsFunction(url:_:_:)`: `PUT`, route not read
- `send(url:_:_:)`: `PUT`, route not read

### `GoogleGmailContracts.API.Users`

- `stop(userId:)`: `POST /gmail/v1/users/{userId}/stop`
- `watch(userId:_:)`: `POST /gmail/v1/users/{userId}/watch`

### `GoogleGmailContracts.API.Users.Drafts`

- `list(userId:_:)`: `GET /gmail/v1/users/{userId}/drafts`
- `create(userId:_:)`: `POST /gmail/v1/users/{userId}/drafts`
- `get(userId:id:_:)`: `GET /gmail/v1/users/{userId}/drafts/{id}`
- `replace(userId:id:_:)`: `PUT /gmail/v1/users/{userId}/drafts/{id}`
- `delete(userId:id:)`: `DELETE /gmail/v1/users/{userId}/drafts/{id}`

### `GoogleGmailContracts.API.Users.Drafts.Resumable`

- `create(userId:_:_:)`: `POST /resumable/upload/gmail/v1/users/{userId}/drafts?uploadType=resumable`
- `replace(userId:id:_:_:)`: `PUT /resumable/upload/gmail/v1/users/{userId}/drafts/{id}?uploadType=resumable`

### `GoogleGmailContracts.API.Users.Drafts.Send`

- `create(userId:_:)`: `POST /gmail/v1/users/{userId}/drafts/send`

### `GoogleGmailContracts.API.Users.Drafts.Send.Resumable`

- `create(userId:_:_:)`: `POST /resumable/upload/gmail/v1/users/{userId}/drafts/send?uploadType=resumable`

### `GoogleGmailContracts.API.Users.Drafts.Send.Upload`

- `multipart(userId:_:)`: `POST /upload/gmail/v1/users/{userId}/drafts/send?uploadType=multipart`
- `create(userId:_:)`: `POST /upload/gmail/v1/users/{userId}/drafts/send?uploadType=media`

### `GoogleGmailContracts.API.Users.Drafts.Upload`

- `multipart(userId:_:)`: `POST /upload/gmail/v1/users/{userId}/drafts?uploadType=multipart`
- `multipart(userId:id:_:)`: `PUT /upload/gmail/v1/users/{userId}/drafts/{id}?uploadType=multipart`
- `create(userId:_:)`: `POST /upload/gmail/v1/users/{userId}/drafts?uploadType=media`
- `replace(userId:id:_:)`: `PUT /upload/gmail/v1/users/{userId}/drafts/{id}?uploadType=media`

### `GoogleGmailContracts.API.Users.History`

- `list(userId:_:)`: `GET /gmail/v1/users/{userId}/history`

### `GoogleGmailContracts.API.Users.Labels`

- `list(userId:)`: `GET /gmail/v1/users/{userId}/labels`
- `create(userId:_:)`: `POST /gmail/v1/users/{userId}/labels`
- `get(userId:id:)`: `GET /gmail/v1/users/{userId}/labels/{id}`
- `replace(userId:id:_:)`: `PUT /gmail/v1/users/{userId}/labels/{id}`
- `update(userId:id:_:)`: `PATCH /gmail/v1/users/{userId}/labels/{id}`
- `delete(userId:id:)`: `DELETE /gmail/v1/users/{userId}/labels/{id}`

### `GoogleGmailContracts.API.Users.Messages`

- `get(userId:id:_:)`: `GET /gmail/v1/users/{userId}/messages/{id}`
- `delete(userId:id:)`: `DELETE /gmail/v1/users/{userId}/messages/{id}`
- `list(userId:_:)`: `GET /gmail/v1/users/{userId}/messages`
- `create(userId:_:_:)`: `POST /gmail/v1/users/{userId}/messages`
- `modify(userId:id:_:)`: `POST /gmail/v1/users/{userId}/messages/{id}/modify`
- `trash(userId:id:)`: `POST /gmail/v1/users/{userId}/messages/{id}/trash`
- `untrash(userId:id:)`: `POST /gmail/v1/users/{userId}/messages/{id}/untrash`

### `GoogleGmailContracts.API.Users.Messages.Attachments`

- `get(userId:id:attachmentId:)`: `GET /gmail/v1/users/{userId}/messages/{id}/attachments/{attachmentId}`

### `GoogleGmailContracts.API.Users.Messages.BatchDelete`

- `create(userId:_:)`: `POST /gmail/v1/users/{userId}/messages/batchDelete`

### `GoogleGmailContracts.API.Users.Messages.BatchModify`

- `create(userId:_:)`: `POST /gmail/v1/users/{userId}/messages/batchModify`

### `GoogleGmailContracts.API.Users.Messages.Import`

- `create(userId:_:_:)`: `POST /gmail/v1/users/{userId}/messages/import`

### `GoogleGmailContracts.API.Users.Messages.Import.Resumable`

- `create(userId:_:_:_:)`: `POST /resumable/upload/gmail/v1/users/{userId}/messages/import?uploadType=resumable`

### `GoogleGmailContracts.API.Users.Messages.Import.Upload`

- `multipart(userId:_:_:)`: `POST /upload/gmail/v1/users/{userId}/messages/import?uploadType=multipart`
- `create(userId:_:_:)`: `POST /upload/gmail/v1/users/{userId}/messages/import?uploadType=media`

### `GoogleGmailContracts.API.Users.Messages.Resumable`

- `create(userId:_:_:_:)`: `POST /resumable/upload/gmail/v1/users/{userId}/messages?uploadType=resumable`

### `GoogleGmailContracts.API.Users.Messages.Send`

- `create(userId:_:)`: `POST /gmail/v1/users/{userId}/messages/send`

### `GoogleGmailContracts.API.Users.Messages.Send.Resumable`

- `create(userId:_:_:)`: `POST /resumable/upload/gmail/v1/users/{userId}/messages/send?uploadType=resumable`

### `GoogleGmailContracts.API.Users.Messages.Send.Upload`

- `multipart(userId:_:)`: `POST /upload/gmail/v1/users/{userId}/messages/send?uploadType=multipart`
- `create(userId:_:)`: `POST /upload/gmail/v1/users/{userId}/messages/send?uploadType=media`

### `GoogleGmailContracts.API.Users.Messages.Upload`

- `multipart(userId:_:_:)`: `POST /upload/gmail/v1/users/{userId}/messages?uploadType=multipart`
- `create(userId:_:_:)`: `POST /upload/gmail/v1/users/{userId}/messages?uploadType=media`

### `GoogleGmailContracts.API.Users.Profile`

- `get(userId:)`: `GET /gmail/v1/users/{userId}/profile`

### `GoogleGmailContracts.API.Users.Settings.AutoForwarding`

- `get(userId:)`: `GET /gmail/v1/users/{userId}/settings/autoForwarding`
- `replace(userId:_:)`: `PUT /gmail/v1/users/{userId}/settings/autoForwarding`

### `GoogleGmailContracts.API.Users.Settings.Cse.Identities`

- `list(userId:_:)`: `GET /gmail/v1/users/{userId}/settings/cse/identities`
- `create(userId:_:)`: `POST /gmail/v1/users/{userId}/settings/cse/identities`
- `get(userId:cseEmailAddress:)`: `GET /gmail/v1/users/{userId}/settings/cse/identities/{cseEmailAddress}`
- `update(userId:cseEmailAddress:_:)`: `PATCH /gmail/v1/users/{userId}/settings/cse/identities/{cseEmailAddress}`
- `delete(userId:cseEmailAddress:)`: `DELETE /gmail/v1/users/{userId}/settings/cse/identities/{cseEmailAddress}`

### `GoogleGmailContracts.API.Users.Settings.Cse.Keypairs`

- `disable(userId:keyPairId:_:)`: `POST /gmail/v1/users/{userId}/settings/cse/keypairs/{keyPairId}:disable`
- `enable(userId:keyPairId:_:)`: `POST /gmail/v1/users/{userId}/settings/cse/keypairs/{keyPairId}:enable`
- `obliterate(userId:keyPairId:_:)`: `POST /gmail/v1/users/{userId}/settings/cse/keypairs/{keyPairId}:obliterate`
- `list(userId:_:)`: `GET /gmail/v1/users/{userId}/settings/cse/keypairs`
- `create(userId:_:_:)`: `POST /gmail/v1/users/{userId}/settings/cse/keypairs`
- `get(userId:keyPairId:)`: `GET /gmail/v1/users/{userId}/settings/cse/keypairs/{keyPairId}`

### `GoogleGmailContracts.API.Users.Settings.Delegates`

- `list(userId:)`: `GET /gmail/v1/users/{userId}/settings/delegates`
- `create(userId:_:)`: `POST /gmail/v1/users/{userId}/settings/delegates`
- `get(userId:delegateEmail:)`: `GET /gmail/v1/users/{userId}/settings/delegates/{delegateEmail}`
- `delete(userId:delegateEmail:)`: `DELETE /gmail/v1/users/{userId}/settings/delegates/{delegateEmail}`

### `GoogleGmailContracts.API.Users.Settings.Filters`

- `list(userId:)`: `GET /gmail/v1/users/{userId}/settings/filters`
- `create(userId:_:)`: `POST /gmail/v1/users/{userId}/settings/filters`
- `get(userId:id:)`: `GET /gmail/v1/users/{userId}/settings/filters/{id}`
- `delete(userId:id:)`: `DELETE /gmail/v1/users/{userId}/settings/filters/{id}`

### `GoogleGmailContracts.API.Users.Settings.ForwardingAddresses`

- `list(userId:)`: `GET /gmail/v1/users/{userId}/settings/forwardingAddresses`
- `create(userId:_:)`: `POST /gmail/v1/users/{userId}/settings/forwardingAddresses`
- `get(userId:forwardingEmail:)`: `GET /gmail/v1/users/{userId}/settings/forwardingAddresses/{forwardingEmail}`
- `delete(userId:forwardingEmail:)`: `DELETE /gmail/v1/users/{userId}/settings/forwardingAddresses/{forwardingEmail}`

### `GoogleGmailContracts.API.Users.Settings.Imap`

- `get(userId:)`: `GET /gmail/v1/users/{userId}/settings/imap`
- `replace(userId:_:)`: `PUT /gmail/v1/users/{userId}/settings/imap`

### `GoogleGmailContracts.API.Users.Settings.Language`

- `get(userId:)`: `GET /gmail/v1/users/{userId}/settings/language`
- `replace(userId:_:)`: `PUT /gmail/v1/users/{userId}/settings/language`

### `GoogleGmailContracts.API.Users.Settings.Pop`

- `get(userId:)`: `GET /gmail/v1/users/{userId}/settings/pop`
- `replace(userId:_:)`: `PUT /gmail/v1/users/{userId}/settings/pop`

### `GoogleGmailContracts.API.Users.Settings.SendAs`

- `list(userId:)`: `GET /gmail/v1/users/{userId}/settings/sendAs`
- `create(userId:_:)`: `POST /gmail/v1/users/{userId}/settings/sendAs`
- `get(userId:sendAsEmail:)`: `GET /gmail/v1/users/{userId}/settings/sendAs/{sendAsEmail}`
- `replace(userId:sendAsEmail:_:)`: `PUT /gmail/v1/users/{userId}/settings/sendAs/{sendAsEmail}`
- `update(userId:sendAsEmail:_:)`: `PATCH /gmail/v1/users/{userId}/settings/sendAs/{sendAsEmail}`
- `delete(userId:sendAsEmail:)`: `DELETE /gmail/v1/users/{userId}/settings/sendAs/{sendAsEmail}`
- `verify(userId:sendAsEmail:)`: `POST /gmail/v1/users/{userId}/settings/sendAs/{sendAsEmail}/verify`

### `GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo`

- `get(userId:sendAsEmail:id:)`: `GET /gmail/v1/users/{userId}/settings/sendAs/{sendAsEmail}/smimeInfo/{id}`
- `delete(userId:sendAsEmail:id:)`: `DELETE /gmail/v1/users/{userId}/settings/sendAs/{sendAsEmail}/smimeInfo/{id}`
- `list(userId:sendAsEmail:)`: `GET /gmail/v1/users/{userId}/settings/sendAs/{sendAsEmail}/smimeInfo`
- `create(userId:sendAsEmail:_:)`: `POST /gmail/v1/users/{userId}/settings/sendAs/{sendAsEmail}/smimeInfo`
- `setDefault(userId:sendAsEmail:id:)`: `POST /gmail/v1/users/{userId}/settings/sendAs/{sendAsEmail}/smimeInfo/{id}/setDefault`

### `GoogleGmailContracts.API.Users.Settings.Vacation`

- `get(userId:)`: `GET /gmail/v1/users/{userId}/settings/vacation`
- `replace(userId:_:)`: `PUT /gmail/v1/users/{userId}/settings/vacation`

### `GoogleGmailContracts.API.Users.Threads`

- `get(userId:id:_:)`: `GET /gmail/v1/users/{userId}/threads/{id}`
- `delete(userId:id:)`: `DELETE /gmail/v1/users/{userId}/threads/{id}`
- `list(userId:_:)`: `GET /gmail/v1/users/{userId}/threads`
- `modify(userId:id:_:)`: `POST /gmail/v1/users/{userId}/threads/{id}/modify`
- `trash(userId:id:)`: `POST /gmail/v1/users/{userId}/threads/{id}/trash`
- `untrash(userId:id:)`: `POST /gmail/v1/users/{userId}/threads/{id}/untrash`

## Laws

- `Google.Gmail.API.Laws.reads(_:)`

## Left out

- Signing in: the client takes an access token, and [google-identity](https://github.com/rule-interfaces/google-identity) gives one. A person consents to the scopes through its authorization-code flow. In a Google Workspace domain that delegates to a service account, the key file of that account signs in as a user, through the product `Google Identity Service` (trait `Service`); `http` is an `HTTP.Client`, and the session asks for a new token before the old one ends, so ask it for `access()` before each use:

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

- Writing the mail itself: `raw` and an upload take the bytes of an RFC 5322 message, which the caller writes.
- Cancelling a resumable upload, and Google's batch endpoint, which sends several calls in one request: the description of the REST API holds neither.

## Notice

This package is independent of Google: it is not made, checked or endorsed by the company.

The files in the `Generated` folders are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from `Tests/Fixtures/openapi.json`, which [rule-codes/google-discovery](https://github.com/rule-codes/google-discovery) makes from Google's own description of the API. That description, `Tests/Fixtures/discovery.json`, is [`discoveries/gmail.v1.json`](https://github.com/googleapis/discovery-artifact-manager/blob/master/discoveries/gmail.v1.json) of googleapis/discovery-artifact-manager, unchanged by us. The weekly update copies it again, so the history of the file says when its copy was made. It keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add.

`swift run --traits Generator "Google Gmail Generator" generate` writes the files again, and `coverage` in its place lists what is missing.
