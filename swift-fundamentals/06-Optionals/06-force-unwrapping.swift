//var name: String? = "Himansu"

// Force unwrap — works here because name actually has a value
//print(name!)

// Now change name to nil and force unwrap again...
//name = nil
//
//print(name!)

//IUO: Implicitly unwrapped optionals — a special case
// An implicitly unwrapped optional is declared with ! instead of ?
// It is treated as optional for storage, but as non-optional for use
//var label: UILabel!   // Implicitly unwrapped — common in IBOutlets

// You can use it without unwrapping syntax
// But if it's nil when you access it, the app still crashes
// label.text = "Hello"   // Crash if label is nil

// You mostly see this in generated Xcode code, not code you write yourself


//safe alternative : Replace ! with if let or ?? in almost every case
var username: String? = nil

// AVOID: force unwrap — crashes if username is nil
// let name = username!   ← don't do this

// PREFER: if let — handles nil safely
if let name = username {
    print(name)
}

// PREFER: ?? with a default — always safe
let name = username ?? "Guest"
print(name)


