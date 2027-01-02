// A regular named function you already know
func greet(name: String) -> String {
    return "Hello, \(name)"
}

// The same logic written as a closure stored in a variable
let greetClosure: (String) -> String = {
    name in return "Hello, \(name)"
}

// Calling them looks almost identical
// Calling them looks almost identical
print(greet(name: "Mia"))  // Hello, Mia!
print(greetClosure("Mia"))  // Hello, Mia!

//Ways to Think About Closures

// No-parameter closure: A closure that takes nothing and returns nothing
let sayHello: () -> Void = {
    print("Hello!")
}

sayHello()

// The type () -> Void means "takes no parameters and returns nothing". This is the simplest possible closure type. You'll see this pattern a lot for button actions and callbacks.

// Closure stored then called: Store in a variable, call it later anywhere
let doubleIt: (Int) -> Int = { number in
    return number * 2
}

let result = doubleIt(5)
print(result)

// Closure passed as argument: The real power: hand a closure to a function
// A function that accepts a closure as a parameter
func runTwice(action: () -> Void) {
    action()
    action()
}

// Passing a closure in — code to run twice
runTwice(action: {
    print("Swift is fun!")
})

// Closure returned from function: Functions can produce and hand back closures
func makeMultiplier(factor: Int) -> (Int) -> Int {
    return { number in
        return number * factor
    }
}

let triple = makeMultiplier(factor: 3)
print(triple(7))
