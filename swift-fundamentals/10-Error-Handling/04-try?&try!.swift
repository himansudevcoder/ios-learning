// try? — Turning Errors into Optional nil
// Full do/catch when you need to handle the specific error
//do {
//    let age = try parseAge(from: "25")
//    print("Age: \(age)")
//} catch {
//    print("Error: \(error)")
//}
//
//// try? when you just need nil on failure — same result, less code
//let age = try? parseAge(from: "25")  // age is Int? (25 if success, nil if throws)
//
//// You can use it with optional binding — the familiar if let pattern
//if let validAge = try? parseAge(from: userInput) {
//    print("Valid age: \(validAge)")
//} else {
//    print("Invalid input")  // we don't know why — and in this context we don't care
//}


// When try? is the right choice: Use it when the error detail doesn't matter to the caller. A classic example: loading optional cached data. If the cache is missing or corrupt, you just fall back to fetching fresh data — you don't need to know which thing went wrong.


// try! — Dangerous but Sometimes Justified

// try!: Crashes immediately if the call throws — use with extreme care
// try! says "I know this won't fail — crash if I'm wrong"
//let url = URL(string: "https://api.example.com")!  // force unwrap — same danger
//let data = try! Data(contentsOf: Bundle.main.url(forResource: "seed", withExtension: "json")!)

// This is only acceptable because:
// 1. seed.json is bundled in the app — it WILL exist
// 2. We control its content — it WON'T be corrupt
// 3. A crash on startup is better than silent wrong behavior

// What happens if it does throw:
// CRASH — "Fatal error: expression unexpectedly raised an error"


// try? with nil coalescing: Provide a fallback value when try? returns nil
// ?? works with try? the same way it works with any optional
let age = (try? parseAge(from: userInput)) ?? 0
// age is 0 if parsing fails — no do/catch needed

// Common in SwiftUI for loading data with a fallback
let config = (try? loadConfig()) ?? Config.defaults

// try? in a map or compactMap: Transform a collection while silently skipping failures
let inputs = ["25", "abc", "30", "-5", "40"]

// compactMap + try? filters out nil results — invalid inputs disappear silently
let validAges = inputs.compactMap { try? parseAge(from: $0) }
// validAges is [25, 30, 40] — "abc" and "-5" were thrown and become nil, then filtered

// try! warning: The one place you'll see try! in production code is loading bundled JSON seed files or other resources that ship with the app. Do not use it on network calls, user-provided data, file paths from user input, or anything that could vary at runtime. If you're not sure, use try? or a full do/catch

