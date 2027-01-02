// Define a protocol — a contract that any conforming type must fulfill
protocol Describable {
    var description: String { get } // must have a readable description property
    func describe() // must have a describe() method
}

// A struct that fulfills the contract
struct Book: Describable {
    var title: String
    var description: String { " A book called \(title)"} // fulfills the property
    
    func describe() {
        print(description) // fulfills the method
    }
}

let swift = Book(title: "Think & Grow Rich")
swift.describe()

// What Can a Protocol Require?
// Property requirement: Require a stored or computed property
protocol Named {
    var name: String { get } // read-only — just needs to be readable
    var nickName: String { get set }  // read-write — must be changeable too
}


// Method requirement: Require a method with specific parameters and return type

protocol Greetable {
    func greet() -> String // must return a String
    func greetPerson(named: String) -> String // with a parameter
}

// Initializer requirement: Require that conforming types have a specific init
protocol Configurable {
    init(name: String) // conforming type must have this initializer
}

struct Widget: Configurable {
    var name: String
    init(name: String) { // fulfills the init requirement
        self.name = name
    }
}


// Multiple protocols: A type can conform to more than one protocol
protocol Flyable {
    func fly()
}

protocol Swimmable {
    func swim()
}

// Duck conforms to both — separated by commas
struct Duck: Flyable, Swimmable {
    func fly() {
        print("Flap Flap")
    }
    
    func swim() {
        print("Splash splash")
    }
}
