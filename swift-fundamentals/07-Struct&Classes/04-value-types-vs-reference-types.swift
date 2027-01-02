//value type (like a struct) or a reference type (like a class

// STRUCT — value type (each copy is independent)
struct PointStruct {
    var x: Int
    var y: Int
}

var pointA = PointStruct(x: 1, y: 2)
var pointB = pointA // Swift makes a full copy of pointA
pointB.x = 99  // changing pointB does NOT affect pointA

print(pointA.x)  // 1 — unchanged
print(pointB.x)  // 99 — only pointB changed


// CLASS — reference type (copies share the same object)
class PointClass {
    var x: Int
    var y: Int
    init(x: Int, y: Int) {
        self.x = x
        self.y = y
    }
}

var classA = PointClass(x: 1, y: 2)
var classB = classA      // classB points to the SAME object as classA
classB.x = 99           // changing classB ALSO changes classA
// ----------
print(classA.x)  // 99 — classA changed too!
print(classB.x)  // 99


// struct (value type): Each variable gets its own independent copy of the data
struct Score {
    var points: Int
}

var playerOne = Score(points: 100)
var playerTwo = playerOne // independent copy
playerTwo.points = 250

print(playerOne.points)  // 100 — not affected
print(playerTwo.points)  // 250

// Great for: most data models in SwiftUI apps
// Safe, predictable — no surprising side effects


// class (reference type): All variables sharing a class instance see the same object
class GameSession {
    var score: Int = 0
    var level: Int = 1
}

let sessionA = GameSession()
let sessionB = sessionA // same object — NOT a copy

sessionA.score = 500     // changes the shared object
print(sessionB.score)    // 500 — sessionB sees the change

// Great for: objects shared across many parts of the app
// Use with care — changes anywhere affect everyone
