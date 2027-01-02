import Foundation

// Step 1: Define an error type (a simple enum for now)
enum AgeError: Error {
    case notANumber    // input wasn't numeric
    case tooYoung      // age was negative
    case unrealistic   // age was over 150
}

// Step 2: Mark the function with "throws" after parameters
func parseAge(from input: String) throws -> Int {
    guard let age = Int(input) else {
        throw AgeError.notANumber // throw stops the function and passes the error up
    }
    guard age >= 0 else {
        throw AgeError.tooYoung
    }
    
    guard age <= 150 else {
        throw AgeError.unrealistic
    }
    return age // only reached if all checks pass
}

// Step 3: Call it with "try" inside a do/catch block

do {
    let age = try  parseAge(from: "24")
    print("Valid age: \(age)") // prints "Valid age: 25"
} catch AgeError.notANumber {
    print("Please enter a number")
} catch AgeError.tooYoung {
    print("Age cannot be negative")
} catch AgeError.unrealistic {
    print("That doesn't seem right")
} catch {
    print("Something went wrong: \(error)") // catch-all for anything unexpected
}



// Variations on the do/catch Pattern
// catch all errors: One catch clause for everything
let userInput: String = "sdflj"
//let userInput = "180"
//let userInput = ""
do {
    let age = try parseAge(from: userInput)
    print("Got age: \(age)")
} catch {
    // "error" is automatically available — it's the thrown value
    print("Failed: \(error)")
}


// catch with binding: Name the error for inspection
do {
    let age = try parseAge(from: userInput)
    print("Got age: \(age)")
} catch let e as AgeError {
    print("Age error: \(e)")
} catch {
    print("Other error: \(error)")
}

// multiple try in one do: Several throwing calls in a single block

//do {
//    let age = try parseAge(from: ageInput)        // first risky call
//    let name = try validateName(nameInput)         // second risky call
//    print("Name: \(name), Age: \(age)")
//} catch {
//    print("Validation failed: \(error)")
//}

// rethrowing functions: Passing errors through from a closure
// rethrows means: "I only throw if the closure passed to me throws"
func processItems(_ items: [String], using transform: (String) throws -> Int) rethrows -> [Int] {
    return try items.map(transform)
}

// You've already used rethrows — map, filter, and forEach all use it!
