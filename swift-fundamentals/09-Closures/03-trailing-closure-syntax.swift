// A function that takes a closure as its last argument
func repeatTime(times: Int, action: () -> Void) {
    for _ in 0..<times {
        action()
    }
}

// Standard syntax — closure is inside the parentheses
repeatTime(times: 3, action: {
    print("Standard")
})


// Trailing closure syntax — closure moves outside the parentheses
repeatTime(times: 3) {
    print("Trailing")
}

// The SwiftUI connection: Button("Tap me") { handleTap() } is trailing closure syntax
// VStack { ... } is the same thing — the content is a closure that's the last (and only) parameter.


// Trailing Closure Patterns: Drop the parentheses entirely
func doSomething(action: () -> Void ) {
    action()
}

// When the closure is the only argument, omit () entirely
doSomething {
    print("Just a trailing closure")
}

// When a function's only parameter is a closure, you can omit the parentheses completely. You'll see this pattern constantly in SwiftUI — VStack { }, Group { }, and many others work exactly this way.

// Multiple trailing closures: Swift 5.3+ syntax for functions with multiple closure parameters
func loadData(onSuccess: () -> Void, onFailure: () -> Void) {
    // simulated success
    onSuccess()
}

// Multiple trailing closures — first one has no label,
// subsequent ones use their parameter labels
loadData {
    print("Data loaded!")
} onFailure: {
    print("Something went wrong.")
}
//  The first closure has no label, subsequent closures use their parameter names as labels. You'll see this in SwiftUI's Alert and animation APIs.


// Trailing closure with return value: The closure still returns a value even in trailing position

func transform(value: Int, using: (Int) -> Int) -> Int {
    return using(value)
}

let result = transform(value: 10) { $0 * 3}
print(result)
