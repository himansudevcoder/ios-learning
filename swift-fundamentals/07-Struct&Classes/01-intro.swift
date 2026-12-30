// Define a struct — this is the blueprint
struct Contact {
    var name: String       // stored property: the contact's name
    var email: String      // stored property: the contact's email
    var age: Int           // stored property: the contact's age
}

// Create an instance — this is a real contact made from the blueprint
var himansu = Contact(name: "Himansu", email: "himansudevcoder@gmail.com", age: 24)

// Access individual properties with dot syntax
print(himansu.name)
print(himansu.email)
print(himansu.age)

var bob = Contact(name: "Bob", email: "Bob@gmail.com", age: 22)
print(bob.name)

// struct with let properties: Use let when a property should never change after creation
struct Product {
    let id: String          // cannot be changed after creation
    var name: String        // can be updated
    var price: Double       // can be updated
}

var item = Product(id: "SKU-001", name: "Notebook", price: 12.99)
item.name = "Premium Notebook" // // fine — name is var
// item.id = "SKU-002"           // error — id is let


// nested struct usage: A struct can have another struct as one of its properties
struct Address {
    var city: String
    var country: String
}

struct User {
    var name: String
    var address: Address // property whose type is another struct
}

let user = User(name: "Himansu", address: Address(city: "Bhubaneswar", country: "India"))
print(user.address.city)
