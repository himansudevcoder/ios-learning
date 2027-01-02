// Non-escaping: closure is called immediately, within the function
func doNow(action: () -> Void ) {
    action() // called here, inline, function is still alive
}

// Escaping: closure is stored and called later, after function returns
var savedActions: [() -> Void] = []

func saveForLater(action: @escaping () -> Void ) {
    savedActions.append(action) // stored — escapes the function
}

saveForLater {
    print("Running later!")
}

saveForLater {
    print("Also later!")
}

// Run them all at some point after saveForLater has returned
savedActions.forEach { $0()}


// @escaping in Real iOS Code
// Network completion handler: The most common use of @escaping in practice
// A function that fetches data and calls a completion handler when done
func fetchUser(id: Int, completion: @escaping (String) -> Void) {
    // Simulating async work — imagine a real network call here
    DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
        completion("User #\(id)") // called 1 second later
    }
}


// Usage — the closure runs after fetchUser has already returned
fetchUser(id: 42) {
    userName in print("Got user: \(userName)")
}

// @escaping + [weak self]: The pairing you'll see everywhere in class-based iOS code
class ProfileViewModel {
    var userName: String = ""
    
    func loadProfile() {
        // @escaping + [weak self] is the standard pattern
        fetchUser(id: 1) { [weak self] user in
            self?.userName = user // self? because it might be nil
        }
    }
}

// This @escaping + [weak self] combination is one of the most common patterns in UIKit-based iOS code.

// Non-escaping is the default: You only need @escaping when Swift tells you to add it
// No @escaping needed — closure is called synchronously and discarded
func applyToAll(_ items: [Int], transform: (int) -> Int) -> [Int] {
    return items.map(transform) // used right here, synchronously
}

// Closures passed to map, filter, sort are non-escaping
