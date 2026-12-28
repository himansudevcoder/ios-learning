//let temperature = 20
//
//var advice: String
//
//if temperature > 25 {
//    advice = "Wear sunscreen!"
//} else {
//    advice = "Bring a jacket."
//}
//
//print(advice)
//
//let quickAdvice = temperature > 25 ? "Wear sunscreen" : "Bring a jacket."
//print(quickAdvice)


// Common Ways to Use the Ternary Operator
// assign a constant: The most common use — set a let constant based on a condition

//let isLoggedIn = true
//let greeting = isLoggedIn ? "Welcome back!" : "Please sign in."
//print(greeting)


// inside string interpolation: Embed a conditional value directly inside a string
//let itemCount = 2
//print("You have \(itemCount) \(itemCount == 1 ? "item" : "items") in your cart.")
//print("You have \(itemCount) \(itemCount > 1 ? "item" : "items") in your cart.")

// with numbers: Produce a different number based on a condition
//let isMember = false
//let price = 10.00
//let finalPrice = isMember ? price * 0.8 : price
//print("Total: \(finalPrice)")


// nested ternary — avoid: A ternary inside a ternary: technically works, but please don't
let score = 75
let grade = score >= 90 ? "A" : score >= 80 ? "B" : score >= 70 ? "C" : "F"
print(grade)
