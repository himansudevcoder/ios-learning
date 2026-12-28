//func sendWelcomeEmail(to name: String, subject: String = "Welcome!") {
//    print("To: \(name)")
//    print("Subject: \(subject)")
//    print("---")
//}
//
//sendWelcomeEmail(to: "Himansu") //  // Uses default subject
//sendWelcomeEmail(to: "Bulu", subject: "You're in!") //  // Overrides the default
//sendWelcomeEmail(to: "Lulu") // // Uses default subject again


// Multiple defaults: More than one parameter can have a default value
//func formatPrice(amount: Double, currency: String = "USD", showDecimal: Bool = true) {
//    if showDecimal {
//        print("\(currency) \(amount)")
//    } else {
//        print("\(currency) \(Int(amount))")
//    }
//}
//
//
//formatPrice(amount: 9.99)
//formatPrice(amount: 9.99, currency: "EUR")
//formatPrice(amount: 9.99, currency: "GBP", showDecimal: false)


// Default Bool: Defaults are great for toggles and optional behaviours
func logMessage(_ message: String, verbose: Bool = false) {
    print("[LOG] \(message)")
    
    if verbose {
        print("-> Details message length = \(message.count)")
    }
}

logMessage("App Launched!") // Simple — verbose defaults to false
logMessage("User tapped button", verbose: true) // Enables extra output
