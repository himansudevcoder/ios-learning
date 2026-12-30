// Creating a set — note the explicit type annotation
var tags: Set<String> = ["Swift", "ios", "Mobile"]

// Inserting an item
tags.insert("apple")

// Inserting a duplicate — nothing happens
tags.insert("Swift")

print(tags.count)

// Checking membership — sets are fast at this
print(tags.contains("ios"))
print(tags.contains("android"))

// Removing an item
tags.remove("mobile")

// Set operations

let setA: Set = [1, 2, 3, 4]
let setB: Set = [3, 4, 5, 6]

print(setA.union(setB)) // all items from both: {1, 2, 3, 4, 5, 6}
print(setA.intersection(setB)) // items in both: {3, 4}
print(setA.subtracting(setB)) // items in setA but not setB: {1, 2}


// Array → Set → Array: Use a Set to remove duplicates from an Array
let rawList = ["swift", "ios", "swift", "mobile", "ios"]
let unique = Array(Set(rawList))
print(unique)


// choosing the right tool: A quick decision guide
// Does order matter? → Array
let messages = ["Hello", "How are you ? ", "Great!"]

// Do you need lookup by name/key? → Dictionary
let config: [String: Bool] = ["darkMode": true, "notification": false]

// Do you need unique values and fast membership checks? → Set
var viewedArticleIDs: Set<Int> = [101, 204, 309]
