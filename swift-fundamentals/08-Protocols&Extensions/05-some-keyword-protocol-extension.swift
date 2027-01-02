protocol Greetable {
    var name: String { get }
    func greet() -> String // required — but we'll provide a default
}

// Protocol extension — adds a default implementation
extension Greetable {
    func greet() -> String {
        return "Hello, I'm \(name)" // default implementation
    }
}

// Uses the default greet() — no need to implement it
struct Robot: Greetable {
    var name: String
}

// Overrides the default with its own implementation
struct Pirate: Greetable {
    var name: String
    func greet() -> String {
        return "Arrr, the name's \(name)"
    }
}

let r = Robot(name: "R2-D2")
let p = Pirate(name: "Blackbeard")
print(r.greet())   // Hello, I'm R2-D2!        ← uses default
print(p.greet())   // Arrr, the name's Blackbeard!  ← overrides


// The some Keyword Demystified
// The problem some solves: Why you can't just use a protocol as the return type directly

// This would be a problem — "any View" loses type information
// func makeView() -> any View { Text("hello") }


// some View says: "I return ONE specific View type, I just won't say which"
func makeView() -> some View {
    Text("Hello from a function")  // Swift knows the return type is Text
}

// Every SwiftUI view uses this exact pattern
struct WelcomeView: View {
    var body: some View {          // "body returns some specific View type"
        Text("Welcome!")              // specifically it's a Text — Swift knows
    }
}

// some View means "this returns one specific concrete type that conforms to View, and I promise it will always be the same type."
// Swift uses this guarantee to optimize the code. You don't have to write the full type — Text or VStack<TupleView<...>> — you just say some View and let Swift figure it out.


// some vs any: Two different ways to use a protocol as a type
// any: "could be any conforming type — unknown at compile time"
let vehicle: [any Vehicle] = [Car(), Bicycle(), Truck()]

// some: "one specific type — Swift knows which at compile time"
func makeVehicle() -> some Vehicle {
    return Car() // always a Car — never changes
}


// Adding methods via protocol extension: Give default behavior to methods not in the protocol definition
protocol Summarizable {
    var title: String { get }
    var content: String { get }
}


// Add a bonus method not listed in the protocol
extension Summarizable {
    func preview() -> String {
        let snippet = String(content.prefix(80))
        return "\(title): \(snippet)..."
    }
}

struct Article: Summarizable {
    var title: String
    var content: String
}

let a = Article(title: "Swift Tips", content: "Extensions are powerful...")
print(a.preview())   // Swift Tips: Extensions are powerful....


// Constrained protocol extensions: Add behavior only to conforming types that meet extra conditions
// Only add this method to arrays of Equatable elements
extension Array where Element: Equatable {
    func countOccurrences(of item: Element) -> Int {
        return self.filter { $0 == item }.count
    }
}

let scores = [95, 78, 95, 88, 95]
print(scores.countOccurrences(of: 95))  // 3

