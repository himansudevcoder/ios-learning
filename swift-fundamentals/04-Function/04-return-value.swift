//func addNumbers(a: Int, b: Int) -> Int {
//    let result =  a + b
//    return result
//}
//
//
//let total = addNumbers(a: 10, b: 25)
//print("Total: \(total)")
//
//let anotherTotal = addNumbers(a: 3, b: 7)
//print("Another total: \(anotherTotal)")


// -> String: Return a String instead of computing it at the call site
//func buildGreeting(name: String) -> String {
//    let message = "Hello, \(name)! Welcome back."
//    return message
//}
//
//let greeting = buildGreeting(name: "Himansu")
//print(greeting)


// -> Bool: Return true or false — great for validation logic
//func isAdult(age: Int) -> Bool {
//    return age >= 18
//}
//
//if isAdult(age: 21) {
//    print("Access granted!")
//} else {
//    print("Access denied.")
//}


// Implicit return: Single-expression functions can omit the return keyword
func square(_ number: Int) -> Int {
    number * number
}

print(square(5))
