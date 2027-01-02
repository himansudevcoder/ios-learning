// The Problem with Returning nil
// Returns nil if conversion fails — but WHY did it fail?
func parseAge(from input: String) -> Int? {
    guard let age = Int(input) else {
        return nil // Could be non-numeric, negative, or over 150 — same nil for all
    }
    
    guard age >= 0 else { return nil }
    guard age <= 150 else { return nil }
    return age
}


let result = parseAge(from: "abc")
// result is nil — but we don't know if it was non-numeric, negative, or too high

// Compile-time error: Caught by Xcode before you run — won't compile
let name: Int = "hello" // Error: cannot assign String to Int

// Runtime failure: Happens while the app is running — compiler can't prevent it
// Looks fine to the compiler — but what if the file doesn't exist?
let data = try Data(contentsOf: someURL)

// Optional vs Error: wo different failure models for two different situations
// Optional: one failure mode, no explanation needed
func findUser(id: Int) -> User? { /* returns nil if not found */ }

// Throwing: multiple failure modes, explanation matters
func loadUserProfile(id: Int) throws -> UserProfile { /* can fail in 3 ways */ }


