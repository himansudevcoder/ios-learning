enum Planet: Int {
    case mercury = 1
    case venus = 2
    case earth = 3
    case mars = 4
}

// Access the raw value
let position = Planet.earth.rawValue  // 3

// Initialize from a raw value — returns an Optional
let maybePlanet = Planet(rawValue: 4)  // Planet.mars
let notPlanet = Planet(rawValue: 99)  // nil

print(position)
print(maybePlanet ?? "unknown")
print(notPlanet ?? "Can't find any planet")


// Raw Value Patterns
// String raw values: Map cases to String values — great for APIs and JSON keys
enum HTTPMethod: String {
    case get    = "GET"
    case post   = "POST"
    case delete = "DELETE"
}

//var request = URLRequest(url: someURL)
//request.httpMethod = HTTPMethod.post.rawValue  // "POST"


// implicit raw values: Int and String enums can auto-assign raw values
// Int: starts at 0, increments automatically
enum Level: Int {
    case beginner, intermediate, advanced
    // rawValues: 0, 1, 2
}

// String: raw value matches the case name
enum Color: String {
    case red, green, blue
    // rawValues: "red", "green", "blue"
}

// CaseIterable: Get all cases as a collection
enum Weekday: String, CaseIterable {
    case monday, tuesday, wednesday
    case thursday, friday
}

for day in Weekday.allCases {
    print(day.rawValue)
}

// monday, tuesday, wednesday, thursday, friday

// Adding CaseIterable gives your enum an allCases property — an array of every case in the order they were defined. Extremely useful for building pickers, menus, or iterating over every option.

// safe initialization: Handle the optional from rawValue init safely

//let code = 3
let code = 8 // No planet with that number

if let planet = Planet(rawValue: code) {
    print("Found planet: \(planet)")
} else {
    print("No planet with that number")
}




