//var contactBook: [String: String] = [
//    "Himansu": "9861-7687",
//    "Bulu": "2343-2344",
//    "Lulu": "2545-8767"
//]
//
//// Reading a value — returns an Optional
//if let phone = contactBook["Bulu"] {
//    print("Bulu's number: \(phone)")
//}
//
//contactBook["Lulu"] = "555-777"
//
//contactBook["Himansu"] = "999-444"
//
//contactBook["Lulu"] = nil
//
//for (name, number) in contactBook {
//    print("\(name): \(number)")
//}
//
//
//print("Total contacts: \(contactBook.count)")


// default value: Provide a fallback when the key might not exist
var contactBook: [String: String] = [
    "Himansu": "9861-7687",
    "Bulu": "2343-2344",
    "Lulu": "2545-8767"
]


let score = contactBook["Unknown", default: "No number"]
//let score = contactBook["Unknown", default: ""]
print(score)


// keys and values: Access all keys or all values separately
let allKeys = Array(contactBook.keys)
let allValues = Array(contactBook.values)

print(allKeys)
print(allValues)

// mixed value types: Store different value types using Any
var userProfile: [String: Any] = [
    "name": "Himansu",
    "age": 24,
    "isPremium": true
]


print(userProfile)
