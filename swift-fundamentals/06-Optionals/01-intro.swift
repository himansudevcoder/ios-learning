// What is an Optional? The Concept of "Maybe"
// A regular String — it must always have a value
//let regularName: String = "Himansu"

// An optional String — it might have a value, or it might be nil
//var optionalName: String? = "Taylor"

// Setting an optional to nil — this means "no value right now"
//var unknownName: String? = nil

// You can also declare an optional without assigning anything
// Swift automatically sets it to nil by default
//var middleName: String?

//print(optionalName)
//print(unknownName)


// Int?: Any type can be made optional — not just String
var age: Int? = 24 // optional Int with a value
var score: Double? = nil // optional Double with no value
var isLoggedIn: Bool? // optional Bool — starts as nil automatically


// Int(): A real-world case where optionals appear automatically
// Int() tries to convert a String to an Int
// It returns an optional because the conversion might fail

let input = "42"
let converted = Int(input) // converted is Int? — might be nil

let bad = "hello"
let result = Int(bed) // result is nil — "hello" is not a number


