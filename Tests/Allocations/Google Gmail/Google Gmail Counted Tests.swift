#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_Gmail
    import HTTP
    import HTTP_Router
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Failures and the refusal coder`() {
            let refusal = Google.Gmail.Failure.Refusal()
            let refused = HTTP.Router.Response(status: .notFound, headers: [], content: nil)
            Self.record("Google.Gmail.Failure.unreachable(_:)", expected: 0) {
                Benchmark.consume(Google.Gmail.Failure.unreachable(Google.Gmail.Failure.unreadable))
            }
            Self.record("Google.Gmail.Failure.unreadable(_:)", expected: 0) {
                Benchmark.consume(Google.Gmail.Failure.unreadable(HTTP.Router.Error.mismatch))
            }
            Self.record("Google.Gmail.Failure.Refusal.parse(_:)", expected: 0) {
                var response = refused
                do throws(HTTP.Router.Error) {
                    Benchmark.consume(try refusal.parse(&response))
                } catch {}
            }
            Self.record("Google.Gmail.Failure.Refusal.serialize(_:into:)", expected: 0) {
                var response = refused
                do throws(HTTP.Router.Error) {
                    try refusal.serialize(.refused(.notFound, nil), into: &response)
                } catch {}
                Benchmark.consume(response)
            }
        }
    }
#endif
