import Foundation
// Add Equatable so we can use == to compare two Temperatures
//struct Temperature: Equatable, Comparable, Hashable {
//    var celsius: Double
//
//    // Comparable requires this one method — Swift synthesizes the rest
//    static func < (lhs: Temperature, rhs: Temperature) -> Bool {
//        return lhs.celsius < rhs.celsius
//    }
//}
//
//let boiling = Temperature(celsius: 100)
//let freezing = Temperature(celsius: 0)
//let body = Temperature(celsius: 37)
//
//print(boiling == freezing)  // false — Equatable
//print(freezing < boiling)  // true — Comparable
//print([boiling, freezing, body].sorted().first!.celsius)  // 0.0

// The Four Protocols Every Beginner Needs
// Equatable: Allows comparison with == and !=
//struct Color: Equatable {
//    var red: Int
//    var green: Int
//    var blue: Int
//}
//
//let red = Color(red: 255, green: 0, blue: 0)
//let red2 = Color(red: 255, green: 0, blue: 0)
//let blue = Color(red: 0, green: 0, blue: 255)
//
//print(red == red2)
//print(red == blue)

// Comparable: Allows sorting and comparison with <, >, <=, >=
//struct Player: Comparable {
//    var name: String
//    var score: Int
//
//    // Required: define what "less than" means for your type
//    static func < (lhs: Player, rhs: Player) -> Bool {
//        return lhs.score < rhs.score  // sort by score
//    }
//}
//
//var players = [
//    Player(name: "Alice", score: 92),
//    Player(name: "Bob",   score: 78),
//    Player(name: "Chen",  score: 88)
//]
//
//print(players.sorted().last!.name)  // Alice — highest score


// Hashable: Allows use as dictionary keys and in Sets
//struct Point: Hashable {
//    var x: Int
//    var y: Int
//}

// Can now be used as a Set element
//var visited: Set<Point> = []
//visited.insert(Point(x: 1, y: 2))
//visited.insert(Point(x: 1, y: 2)) // duplicate, won't be added
//print(visited.count)
//
//// Can also be a dictionary key
//var labels: [Point: String] = [:]
//labels[Point(x: 0, y: 0)] = "Origin"

//print(labels)


// Codable: Encode and decode to/from JSON and other formats
struct User: Codable { // Codable = Encodable + Decodable
    var name: String
    var age: Int
}

// Encode to JSON
let user = User(name: "Himansu", age: 24)
let encoder = JSONEncoder()
if let data = try? encoder.encode(user) {
    print(String(data: data, encoding: .utf8)!)  // {"name":"Alice","age":28}
}

// Decode from JSON
let json = """
{"name":"Bob","age":35}
""".data(using: .utf8)!
let decoded = try? JSONDecoder().decode(User.self, from: json)
print(decoded?.name ?? "nil")   // Bob

//Identifiable    Use in SwiftUI List/ForEach — requires var id property


