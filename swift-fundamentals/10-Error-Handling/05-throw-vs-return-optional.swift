// The Decision Framework
// OPTIONAL: absence is the only possible outcome, no explanation needed
func findUser(id: Int) -> User? {
    return users.first { $0.id == id }  // nil means "not found" — clear and sufficient
}

// OPTIONAL: string-to-type conversion — absence is the only meaningful result
let number = Int("abc")  // nil — this is how Apple designed it

// THROWING: multiple failure modes, each meaningful
func loadFile(at path: String) throws -> Data {
    // Could fail because: file missing, no read permission, corrupted
    return try Data(contentsOf: URL(fileURLWithPath: path))
}

// THROWING: failure should never be silently ignored
func savePurchase(_ purchase: Purchase) throws {
    // If this fails, the user needs to know. Returning nil would be wrong.
}


// How Apple Makes This Choice
// Optional initializers: Apple uses optionals for simple conversions
// Int("123") returns Optional — failure mode is simple and singular
let n = Int("123")  // Int? — either it worked or it didn't

// URL(string:) returns Optional — nil if the string is malformed
let url = URL(string: "not a url")  // URL? — simple yes/no

// Data(contentsOf:) throws — file operations can fail in many distinct ways
let data = try Data(contentsOf: someURL)  // throws — gives you the reason


// Combining both: A function can throw AND return an optional
// This function throws on real errors, but returns Optional for "not found"
func loadUserIfExists(id: Int) throws -> User? {
    let data = try fetchFromDatabase(id: id)  // can throw DatabaseError
    guard let user = decode(data) else {
        return nil  // no user found — nil is appropriate here
    }
    return user
}

do {
    if let user = try loadUserIfExists(id: 42) {
        print("Found: \(user.name)")
    } else {
        print("No user with that ID")  // nil result — not an error
    }
} catch {
    print("Database error: \(error)")  // thrown error — real failure
}


// Result type: A third option: explicit success or failure value
// Result is a built-in enum with two cases
func fetchUser(id: Int, completion: (Result<User, NetworkError>) -> Void) {
    // Used with completion handlers (older async pattern)
    // Modern code uses throws with async/await instead
    completion(.success(User(name: "Alex")))
    // or: completion(.failure(.noConnection))
}

// Handling a Result
fetchUser(id: 1) { result in
    switch result {
    case .success(let user):  print("Got \(user.name)")
    case .failure(let error): print("Failed: \(error)")
    }
}

