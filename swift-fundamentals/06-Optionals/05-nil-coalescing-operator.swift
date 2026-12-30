//var nickname: String? = nil
//let displayName = nickname ?? "Anonymous"
//print(displayName)

//var savedVolume: Int? = 75
//var savedVolume: Int? = nil
//let volume = savedVolume ?? 50
//print(volume)
//
//var profileColor: String? = nil
//print("Theme color: \(profileColor ?? "blue")")
//

//chaining ?? : Multiple fallbacks in sequence
var preferredName: String? = nil
var username: String? = nil


// Try preferredName first, then username, then fall back to "Guest"
let displayName = preferredName ?? username ?? "Guest"
print(displayName)

// ?? in print: Avoid "Optional(...)" in console output
var city: String?  = nil

// Without ??: prints "Optional(nil)" or "nil"
print(city)

// With ??: always prints a clean String
print(city ?? "Unknown city")

// Also useful inside string interpolation
print("Location: \(city ?? "Not set")")
