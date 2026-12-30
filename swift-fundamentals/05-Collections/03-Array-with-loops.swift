let temperatures = [22.5, 18.0, 30.1, 25.4, 19.8]

for temp in temperatures {
    print("Temperature: \(temp)% C")
}

print("Hot Days:")
for temp in temperatures {
    if temp > 25.0 {
        print("\(temp)% C is a hot day")
    }
}

var total: Double = 0.0
for temp in temperatures {
    total += temp // // add each temperature to total
}

let average = total / Double(temperatures.count)
print("Average: \(average)")


// enumerated(): Loop with both the index and the value
let players = ["Himansu", "Bulu", "Lulu"]
for (index, player) in players.enumerated() {
    print("Player \(index + 1): \(player)")
}


// indices: Loop using index numbers directly
let items = ["A", "B", "C"]
for i in items.indices {
    print("Index \(i): \(items[i])")
}


// forEach: Alternative iteration using a closure
let names = ["Himansu", "Bulu", "Lulu"]
names.forEach {name in
    print("Hello \(name)")
}
