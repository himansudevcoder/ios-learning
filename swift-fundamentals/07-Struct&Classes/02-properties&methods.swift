struct BankAccount {
    // Properties — the data this struct holds
    let owner: String
    var balance: Double
    
    // Computed property — calculated from other properties, not stored
    var formattedBalance: String {
        "$\(balance)" // returns a formatted string
    }
    
    // Method — a function defined inside the struct
    func printSummary() {
        print("\(owner)'s balance: \(formattedBalance)")
    }
    
    // Method that takes a parameter
    func canAfford(amount: Double) -> Bool {
        return balance >= amount // returns true if balance covers the amount
    }
}

var account = BankAccount(owner: "himansu", balance: 500.0)
account.printSummary()  // call a method with dot syntax
print(account.canAfford(amount: 200.0)) // true
print(account.canAfford(amount: 750.0)) // false
print(account.formattedBalance)
