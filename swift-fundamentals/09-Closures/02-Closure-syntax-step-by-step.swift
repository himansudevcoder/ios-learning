// Step 0: A named function for comparison — the baseline
//func add(a: Int, b: Int) -> Int {
//    return a + b
//}

// Step 1: Full explicit closure — nothing omitted
//let addFull: (Int, Int) -> Int = { (a: Int, b: Int) -> Int in return a + b }
//print(addFull(3, 4))

// The Five-Step Reduction
// Step 2: Remove inline types: Swift infers parameter types from the variable annotation
// Swift already knows the types from the annotation on the left
// So we can drop them from inside the closure

//let addStep2: (Int, Int) -> Int = { (a, b) -> Int in
//    return a + b
//}
//print(addStep2(3, 4))

// Step 3: Remove return keyword: Single-expression closures implicitly return their result
// When the closure body is a single expression,
// Swift returns it automatically — no "return" needed
//let addStep3: (Int, Int) -> Int = { a, b in a + b}
//print(addStep3(3, 4))

// This is called implicit return
// If your closure has multiple statements, you still need return

// Step 4: Shorthand argument names: Replace parameter names with $0, $1, $2...
// Swift provides automatic names $0, $1, $2 for each parameter
// When you use them, you drop the parameter list and "in" entirely

//let addStep4: (Int, Int) -> Int = { $0 + $1}
//print(addStep4(3, 4))


// Step 5: Operator shorthand: For simple operations, an operator itself is a closure
// For very simple closures like adding two Ints,
// Swift accepts an operator as the entire closure
//let numbers = [3, 1, 4, 1, 5]
//let sorted = numbers.sorted(by: < )
//print(sorted)

// All 5 steps side by side: The same closure at every level of verbosity
// Step 1 — Full explicit
//{ (a: Int, b: Int) -> Int in return a + b}

// Step 2 — Types inferred
//{ (a, b) -> in return a + b}

// Step 3 — Implicit return
//{ a, b in a + b}

// Step 4 — Shorthand argument names
//{ $0 + $1 }

// Step 5 — Operator shorthand (only works in specific contexts)
//+
