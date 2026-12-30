//var username: String? = "Himansu"
//var username: String? = nil

// if let opens the box and checks what's inside
//if let name = username {
//    // Inside this block, "name" is a regular String (not optional)
//    // We know it has a value because we only get here if username wasn't nil
//    print("Welcome back, \(name)!")
//} else {
//    // We get here if username was nil
//    print("No username found.")
//}


// Now let's try it with a nil value
//var middlename: String? = nil

//if let middle = middlename {
//    print("Middle name: \(middle)")
//} else {
//    print("No middle name provided.")
//}

// If you try to use name after the closing curly brace, Swift will tell you it doesn't exist
//print(middle) // cannot find 'middle' in scope


// shadowing: Reuse the same name for the unwrapped constant (Swift 5.7+)
//var username: String? = "Himansu"
//var username: String? = nil

// Modern Swift (5.7+) lets you reuse the same name
// instead of writing "if let name = username"
//if let username {
//    print("Welcome, \(username)")
//} else {
//    print("username not provided")
//}


// multiple: Unwrap several optionals at once
//var firstName: String? = "Himansu"
//var firstName: String? = nil
//var lastName: String? = "Naik"
//var lastName: String? = nil

// Unwrap both in one if let — only runs if BOTH have values
//if let first = firstName, let last = lastName {
//    print("Full name: \(first) \(last)")
//} else {
//    print("One or both names are missing.")
//}


// where: Add an extra condition alongside the unwrap
//var age: Int? = 17
//var age: Int? = 29
//// Unwrap AND check a condition in one step
//if let userAge = age, userAge >= 18 {
//    print("Access granted.")
//} else {
//    print("Access denied.") // // Runs — age is 17
//}


// Int() + if let: The most common pattern you'll use in real apps
// User typed something — we don't know if it's a valid number
//let userInput = "42"
let userInput = "forty-two"

if let number = Int(userInput) {
    // userInput was a valid number — number is an Int here
    print("You entered: \(number)")
    print("Doubled: \(number * 2)")
} else {
    print("That wasn't a valid number.")
}
