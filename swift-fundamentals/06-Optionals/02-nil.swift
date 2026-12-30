var username: String? = "himansu"

// This will NOT compile. Swift says: Value of optional type
// 'String?' must be unwrapped to refer to member 'count'
//let length = username.count // ERROR

// You also can't use an optional String directly where a String is expected
//func greet(name: String) {
//    print("Hello, \(name)")
//}

//greet(name: username)

// You also can't assign nil to a regular variable
//var regularName: String = nil // ERROR — regular types can never be nil

// Type mismatch: What Xcode's error actually means
// The error message Swift gives you is actually telling you exactly what to do

var scope: Int? = 95

// This gives: "Value of optional type 'Int?' must be unwrapped"
let doubled = score * 2 // ERROR

// "must be unwrapped" means: open the box first, then use what's inside
// The next lessons show you exactly how to do that

// nil history: Why this problem has a name: "The Billion Dollar Mistake"

// Tony Hoare, who invented null references in 1965, later called it
// "my billion-dollar mistake" — null/nil has caused so many bugs and
// crashes across the history of software that the cost is incalculable.

// Swift was designed so that nil can only exist where you explicitly
// allow it (by using the ? suffix) and must be handled before use.
// This turns what used to be a runtime crash into a compile-time error.
