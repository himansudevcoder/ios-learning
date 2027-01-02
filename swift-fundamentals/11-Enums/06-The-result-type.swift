enum NetworkError: Error {
    case badURL
    case noData
    case decodingFailed
}

// A function that returns a Result instead of throwing
func fetchUsername(for id: Int) -> Result<String, NetworkError> {
    guard id > 0 else {
        return .failure(.badURL)
    }
    // Simulating a successful response
    return .success("chris_ching")
}

// Calling the function and handling the result
let result = fetchUsername(for: 42)

switch result {
case .success(let username):
    print("Hello, \(username)!")
case .failure(let error):
    print("Error: \(error)")
}


// Working with Result
// .get(): Convert a Result into a throwing expression
do {
    let username = try result.get()
    print("Got: \(username)")
} catch {
    print("Failed: \(error)")
}

// .map(): Transform the success value without unwrapping
let uppercased = result.map { $0.uppercased() }
// If result was .success("chris_ching"), uppercased is .success("CHRIS_CHING")
// If result was .failure(error), uppercased is still .failure(error) — unchanged

// throws vs Result: When to choose one over the other
// Use throws when the caller should handle the error immediately
func loadFile() throws -> String { /* ... */ }

// Use Result when you need to store or pass along the outcome
func fetchData(completion: (Result<Data, Error>) -> Void) { /* ... */ }

// In async/await code you'll mostly use throws
func fetchDataAsync() async throws -> Data { /* ... */ }


// converting from throws: Wrap a throwing call in a Result
let fileResult = Result { try loadFile() }
// fileResult is Result<String, Error>
// Success if loadFile() returned, failure if it threw


