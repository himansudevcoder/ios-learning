protocol Vehicle {
    var numberOfWheels: Int { get }  // read-only property requirement
    var color: String { get set }  // read-write property requirement
    func describe() -> String // method requirement
}

struct Bicycle: Vehicle {
    var numberOfWheels: Int = 2 // stored property — fulfills { get }
    var color: String // stored property — fulfills { get set }
    
    func describe() -> String {
        return "A \(color) bicycle with \(numberOfWheels) wheels"
    }
}

var myBike = Bicycle(color: "red")
print(myBike.describe()) // A red bicycle with 2 wheels


// Conformance Patterns
// Conformance in the declaration: Most common — list the protocol right where you define the type

struct Car: Vehicle { // declare conformance here
    var numberOfWheels: Int = 4
    var color: String
    func describe() -> String {
        return "A \(color) car"
    }
}

// Conformance in an extension: Separate the conformance logic into its own block

struct Truck { // core type defined here
    var color: String
    var payload: Double
}

extension Truck: Vehicle { // conformance added separately
    var numberOfWheels: Int { 18 } // computed property fulfills { get }
    func describe() -> String {
        return "A \(color) truck carrying \(payload)kg"
    }
}


// Protocol as a type: Use the protocol name as the type of a variable
let vehicles: [any Vehicle ] = [
    Bicycle(color: "blue"),
    Car(color: "red"),
    Truck(color: "black", payload: 5000)
]

// Call describe() on each — Swift knows they all have it
for vehicle in vehicles {
    print(vehicle.describe())
}

// Mutating methods: Protocol methods that modify struct properties need mutating
protocol Resettable {
    mutating func reset() // protocol marks it mutating
}

struct Counter: Resettable {
    var count = 0
    mutating func reset() { // struct also marks it mutating
        count = 0
    }
}
