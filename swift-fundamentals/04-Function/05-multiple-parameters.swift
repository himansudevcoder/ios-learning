//func describeProduct(name: String, price: Double, inStock: Bool) -> String {
//    let availability = inStock ? "In stock" : "Out of stock"
//    return "\(name) - \(price) - \(availability)"
//}
//
//let desc1 = describeProduct(name: "Swift book", price: 29.99, inStock: true)
//let desc2 = describeProduct(name: "iOS Course", price: 49.00, inStock: false)
//
//print(desc1)
//print(desc2)


// External + internal labels: Give a parameter different names at the call site vs inside the body
//func greet(user name: String){ // 'user' is the external label, 'name' is used inside
//    print("Hello, \(name)") // Inside the body, use 'name'
//}
//
//greet(user: "Himansu")  // At the call site, use 'user'
//


// Mixed types: Parameters can be any combination of types
func calculateTip(billAmount: Double, tipPercent: Double) -> Double {
    return billAmount * (tipPercent / 100)
}

let tip = calculateTip(billAmount: 45.50, tipPercent: 18)
print("Tip: \(tip)")
