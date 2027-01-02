let scores = [72, 88, 45, 95, 61, 90]
// map — transform every element
//let grades = scores.map {
//    score in
//    score >= 90 ? "A" : score >= 80 ? "B" : score >= 70 ? "C" : "F"
//}
//
//print(grades)

// filter — keep only elements that pass the test
//let passing = scores.filter {$0 >= 70}
//print(passing)

// reduce — combine all elements into one value
//let total = scores.reduce(0) { $0 + $1 }
//print(total)


//print(grades)   // ["C", "B", "F", "A", "F", "A"]
//print(passing)  // [72, 88, 95, 90]
//print(total)    // 451


// Each Function in Depth
// map — transform elements: Apply a transformation to every element, producing a new array
//let names = ["Himansu", "Bulu", "Lulu"]
//// Transform each String to uppercase
//let uppercased = names.map{ $0.uppercased()}
//let lengths = names.map {$0.count}
//print(uppercased)
//print(lengths)

// filter — select elements: Keep only elements where the closure returns true
//let words = ["swift", "apple", "ios", "swiftui", "xcode"]
//// Keep only words that contain "swift"
//let swiftWords = words.filter {$0.contains("swift")}
//// Keep only long words
//let longWords = words.filter { $0.count > 4}
//
//print(swiftWords)
//print(longWords)


// reduce — combine to one value: Accumulate all elements into a single result
let prices = [9.99, 14.99, 4.99, 29.99]
// Sum all prices — start at 0.0, add each price to the running total
let total = prices.reduce(0.0) {runningTotal, price in runningTotal + price}

// Build a sentence from an array of words
//let sentence = ["Swift", "is", "great"].reduce(""){ $0 + ($0.isEmpty ? "" : " " ) + $1}
//
//print(total)
//print(sentence)


// Chaining map, filter, reduce: Combine operations in sequence for readable data pipelines
let transactions = [50, -20, 200, -5, 75, -100]

// Step 1 — filter: keep only positive transactions
// Step 2 — map: apply a 10% bonus
// Step 3 — reduce: sum them all up
let bonusTotal = transactions
    .filter { $0 > 0 }
    .map { Double($0) * 1.1 }
    .reduce(0, +)

print(bonusTotal)  // 357.5


// compactMap: Like map, but automatically removes nil results
let strings = ["1", "two", "3", "four", "5"]
// Int("two") returns nil — compactMap removes those
let numbers = strings.compactMap { Int($0)}
print(numbers)
print(strings)
