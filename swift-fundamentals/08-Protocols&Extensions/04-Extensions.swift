// Extend Swift's built-in String type with a new computed property
//extension String {
//    var wordCount: Int {
//        // split by whitespace and count non-empty components
//        return self.split(separator: " ").count
//    }
//    
//    func shout() -> String {
//        return self.uppercased() + "!!!"
//    }
//}
//
//let sentence = "Swift is really fun"
//print(sentence.wordCount)
//print(sentence.shout())

// Extension Patterns:
// Extending your own type: Add new computed properties and methods to a type you wrote
//struct Rectangle {
//    var width: Double
//    var height: Double
//}
//
//// Add geometry helpers in a separate extension
//extension Rectangle {
//    var area: Double { width * height }
//    var perimeter: Double { 2 * (width + height)}
//    var isSquare: Bool {
//        width == height
//    }
//}


// Extending Int and Double: Add convenience helpers to numeric types
//extension Int {
//    var isEven: Bool { self % 2 == 0}
//    var squared: Int { self * self }
//    func times(_ action: () -> Void ) {
//        for _ in 0...self { action() }
//    }
//}
//
//print(7.isEven)
//print(5.squared)
//3.times { print("hello")}


// Protocol conformance in extension: Add protocol conformance to an existing type retroactively
//struct Product {
//    var name: String
//    var price: Double
//}
//
//// Add Codable conformance later, in an extension
//extension Product: Codable { }  // empty — Swift synthesizes everything
//
//// Add a custom description in another extension
//extension Product: CustomStringConvertible {
//    var description: String {
//        "\(name) — $\(String(format: "%.2f", price))"
//    }
//}


// Organizing a SwiftUI view: Split a large view into logical extensions
struct ProfileView: View {
    var username: String
    
    var body: some View {
        VStack { avatarSection; statsSection }
    }
}

// Keep sub-views in extensions for readability
extension ProfileView {
    var avatarSection: some View {
        Image(systemName: "person.circle")
    }
    
    var statsSection: some View {
        Text(username)
    }
}
