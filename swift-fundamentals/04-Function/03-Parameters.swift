//func greetUser(name: String) {
//    print("Hello, \(name)")
//    print("We're glad, you are here!")
//}
//
//greetUser(name: "Himansu")
//greetUser(name: "Bulu")


// Int parameter: Parameters can be any type — not just String
//func printScore(score: Int) {
//    print("Your score is \(score) points.")
//}
//
//printScore(score: 42)
//printScore(score: 100)


// Bool parameter: Use a parameter to control conditional logic inside the function
//func showStatus(isLoggedIn: Bool) {
//    if isLoggedIn {
//        print("Welcome back!")
//    } else {
//        print("Please sign in.")
//    }
//}
//
//showStatus(isLoggedIn: true)
//showStatus(isLoggedIn: false)


// _ underscore label: Omit the label at the call site for cleaner syntax
func printLine(_ text: String) {
    print(text)
}

printLine("Hello!")
printLine("Goodbye!")
