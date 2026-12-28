import JSON
import JSON_Macros

extension Google.Gmail.Failure.Refusal {
    @Coded
    struct Content: JSON.Coded {
        var error: Google.Gmail.Failure.Explanation
    }
}
