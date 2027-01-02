//The Basic Syntax
// A function marked async can do slow work without blocking the caller
func fetchUsername() async -> String {
    // await tells Swift: pause here, but don't block the thread
    // Other code can run while we wait for this to finish
    try? await Task.sleep(for: .seconds(1))  // simulate network delay
    return "Himansu"
}


// To call an async function, you must use await
// This only works inside another async context
func loadProfile() async {
    let name = await fetchUsername() // pause here until fetchUsername finishes
    print("Welcome, \(name)!")          // then continue from here
}
