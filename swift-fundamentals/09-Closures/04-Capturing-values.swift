// A counter using value capture
//func makeCounter() -> () -> Int {
//    var count = 0  // local variable in makeCounter
//    let increment: () -> Int = {  // closure captures count
//        count += 1  // modifies the captured variable
//        return count  // returns its current value
//    }
//    return increment  // returns the closure itself
//}

//let counter = makeCounter()  // makeCounter finishes, but count lives on
//print(counter())
//print(counter())
//print(counter())
//
//let counter2 = makeCounter()
//print(counter2())

/*
 Closures are reference types: Because closures capture by reference by default, two closures that both capture the same variable will share it. Changes made through one closure are visible when calling the other. This can be surprising if you expect independent copies.
*/

// Capture Lists
// Capture by value with [x]: Force a copy at the time the closure is created
var score = 100
// Capture by reference — sees future changes to score
let byRef = { print(score) }

// Capture by value — takes a snapshot of score right now
let byVal = { [score] in print(score) }

//score = 200

//byRef()
//byVal()

// The square brackets before in are a capture list. Writing [score] tells Swift to make a copy of score at the moment the closure is created. Later changes to the original variable don't affect the captured copy.

// [weak self]: Avoid retain cycles in class-based code
class DataLoder {
    var results: [String] = []

    func load() {
        // [weak self] prevents a retain cycle
        // self becomes Optional inside the closure
        someAsyncOperation { [weak self] in self?.results.append("new item")
        }
    }
}

// [unowned self]: Like weak, but non-optional — use only when certain
class ViewController {
    func setup() {
        // unowned: self will definitely exist when closure runs
        someOperation { [unowned self] in
            print(self)  // no optional needed — but crashes if self is gone
        }
    }
}

// When to use [weak self]: In practice, if you're in a class and writing a closure that will run asynchronously (like a network callback or a timer) and uses self, add [weak self]. It's a good habit that prevents a common class of memory bugs.


