//var score = 150
//print("Your score is:", score)

// String interpolation: \( ) inside a string
var score = 150
var playerName = "Himansu"

print("Your score is \(score)")
print("Great job, \(playerName)")
print("\(playerName) has \(score) points.")

// You can put expressions inside \( )
var items = 3
var priceEach = 4.99

// A calculation inside the interpolation
print("Total: $\(Double(items) * priceEach)")
//print("Total: $\(items * Int(priceEach))")

// Combining two strings

var firstName = "Himansu"
var lastName = "Naik"
print("Fulll name: \(firstName) \(lastName)")

var isPremium = true
print("Premium account: \(isPremium)")
