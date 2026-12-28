//let names = ["Himansu", "Lulu", "Bulu"]
//for name in names {
//    print("Hello, \(name)!")
//}


// More Array Loop Patterns
// Loop over numbers: Arrays can hold any type, not just strings
//let scores = [95, 83, 64, 22]
//for score in scores {
//    if score >= 90 {
//        print("\(score) - Great job!")
//    } else {
//        print("\(score) - Keep practicing")
//    }
//}

// enumerated(): Get both the position and the value at the same time
//let fruits = ["Apple", "Mango", "Orange"]
//for (index, fruit) in fruits.enumerated() {
//    print("\(index + 1). \(fruit)")
//}


// Loop to build a result: Use a variable outside the loop to accumulate values
let prices = [4.99, 12.50, 7.00]
var total = 0.0

for price in prices {
    total += price
}

//print("Total: \(total)")
print("Total: \(Int(total))")
