//var fruits = ["Apple", "Banana", "Cherry"]

// append — adds one item to the end
//fruits.append("Mango")
//print(fruits)


// insert — adds an item at a specific index
//fruits.insert("Kiwi", at: 1)
//print(fruits)

// remove — removes the item at a specific index
//fruits.remove(at: 0)
//print(fruits)

//print(fruits.contains("Banana"))
//print(fruits.contains("Apple"))

// first and last — optional properties
//print(fruits.first!)
//print(fruits.last!)

// Count
//print(fruits.count)


// += operator: Append multiple items at once
var numbers = [1, 2, 3]
numbers += [4, 5, 6]
print(numbers)


// .removeAll(): Clear every item from the array
var cart = ["Shirt", "Shoe", "Hat"]
cart.removeAll()
print(cart.count)
print(cart.isEmpty)

// subscript assignment: Update an item at a specific index
var  colors = ["Red", "Green", "Blue"]
colors[1] = "Yellow"
print(colors)


// .sorted() / .reversed(): Get a reordered version of the array
let raw = [5, 2, 8, 1]
let ascending = raw.sorted()
let descending = raw.sorted(by: >)
let flipped    = raw.reversed()

print(raw)
print(ascending)
print(descending)
print(flipped)
