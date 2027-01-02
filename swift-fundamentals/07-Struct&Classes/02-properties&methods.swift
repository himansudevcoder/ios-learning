//struct BankAccount {
//    // Properties — the data this struct holds
//    let owner: String
//    var balance: Double
//    
//    // Computed property — calculated from other properties, not stored
//    var formattedBalance: String {
//        "$\(balance)" // returns a formatted string
//    }
//    
//    // Method — a function defined inside the struct
//    func printSummary() {
//        print("\(owner)'s balance: \(formattedBalance)")
//    }
//    
//    // Method that takes a parameter
//    func canAfford(amount: Double) -> Bool {
//        return balance >= amount // returns true if balance covers the amount
//    }
//}

//var account = BankAccount(owner: "himansu", balance: 500.0)
//account.printSummary()  // call a method with dot syntax
//print(account.canAfford(amount: 200.0)) // true
//print(account.canAfford(amount: 750.0)) // false
//print(account.formattedBalance)

// computed property: Derive a value from stored properties — no stored value needed
//struct Rectangle {
//    var width: Double
//    var height: Double
//    
//    // computed — calculated from width and height, not stored
//    var area: Double {
//        width * height
//    }
//    
//    var perimeter: Double {
//        2 * (width + height)
//    }
//    
//}
//
//let rect = Rectangle(width: 10, height: 5)
//print(rect.area)
//print(rect.perimeter)

// method with return value: Methods can accept parameters and return any type
struct TemperatureConverter {
    var celsius: Double
    
    func toFahrenheit() -> Double {
        (celsius * 9 / 5) + 32
    }
    
    func isFreezing() -> Bool {
        celsius <= 0
    }
    
}

let temp = TemperatureConverter(celsius: 22)
print(temp.toFahrenheit())
print(temp.isFreezing())
