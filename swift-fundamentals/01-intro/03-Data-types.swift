// String

var name: String = "Himansu"
var city = "Bhubaneswar" // Swift infers this is a String
var emptyText = "" // An empty String is still a String

// Int - Integer
var age: Int = 24
var score = 1500
var temperature = -5

// Double - Numbers with decimal points
var price: Double = 9.99
var height = 1.75
var pi = 3.14159

// Bool
var isLoggedIn: Bool = false
var hasCompletedLevel = true
var isPremiumUser = false

// Type inference: Swift is smart

// With explicit type annotation (the part after the colon)
var name: String = "Himansu"
var score: Int = 100

// Without — Swift infers the same types automatically
var name2 = "Jordan"   // Swift sees quotes → String
var score2 = 100       // Swift sees whole number → Int
var price = 4.99       // Swift sees decimal → Double
var done = true        // Swift sees true/false → Bool


// You can't mix types
var score = 100

score = "one hundred" // Can't mix types

score = 200
