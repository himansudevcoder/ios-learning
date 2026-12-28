//let items = ["pen", "notebook", "scissors", "tape", "stapler"]
//let target = "scissors"
//
//for item in items {
//    print("Checking: \(item)")
//    if item == target {
//        print("Found it!")
//        break
//    }
//}


//let numbers = [3, -1, 7, -5, 2, 9]
//
//for number in numbers {
//    if number < 0 {
//        continue
//    }
//    print("Positive: \(number)")
//}


// More Patterns with Break and Continue
// break in while: Exit a while loop when a condition inside is met

//var energy = 100
//
//while true {
//    energy -= 15
//    print("Energy remaining: \(energy)")
//    if energy <= 0 {
//        print("Out of energy!")
//        break
//    }
//}


// continue to filter: Use continue to process only items that match a condition
//let words = ["swift", "xcode", "apple", "ios", "swiftui"]
//
//for word in words {
//    if !word.hasPrefix("swift") {
//        continue
//    }
//    print("Swift-related: \(word)")
//}


// labeled break: Break out of a specific outer loop from inside a nested one
outerLoop: for i in 1...3 {
    for j in 1...3 {
        if i == 2 && j == 2 {
            print("Stopping everything at \(i), \(j)")
            break outerLoop
        }
        print("\(i), \(j)")
    }
}
