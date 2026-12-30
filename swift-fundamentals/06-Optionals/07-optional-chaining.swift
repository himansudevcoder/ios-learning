// Set up some simple structs to model the data
struct Address {
    var street: String
    var postalCode: String
}

struct UserProfile {
    var name: String
    var address: Address? // Address is optional — not all users have one
}

struct App {
    var currentUser: UserProfile? // User is optional — might not be logged in
}

var app = App(currentUser: nil)

// Optional chaining with ?.  — each ? means "if this exists, keep going"
// If any part of the chain is nil, the whole expression returns nil

let postalCode = app.currentUser?.address?.postalCode
print(postalCode ?? "No postal code available")
// No postal code available — because currentUser was nil

// Now let's give the app a logged-in user with an address
let address = Address(street: "100 Main St", postalCode: "M5V 1A1")
let user = UserProfile(name: "Himansu", address: address)
app.currentUser = user

let code = app.currentUser?.address?.postalCode
print(code ?? "No postal code available")


//method chaining: Call methods on optional values with ?.method()
var optionalText: String? = "hello world"

// Call a method on an optional using optional chaining
let uppercased = optionalText?.uppercased()
print(uppercased ?? "no text")

var nilText: String? = nil
let result = nilText?.uppercased()
print(result ?? "no text")


//?. + if let: Combine optional chaining with if let for a final unwrap
struct Company {
    var ceo: String?
}

struct Employee {
    var company: Company?
}

var employee = Employee(company: Company(ceo: "Himansu"))

// Use optional chaining to navigate the chain, then unwrap the final result
if let ceoName = employee.company?.ceo {
    print("CEO: \(ceoName)")
} else {
    print("No CEO found")
}


