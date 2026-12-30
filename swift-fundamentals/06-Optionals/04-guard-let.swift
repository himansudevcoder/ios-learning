func loadProfile(userID: String?) {
    // guard let: if userID is nil, we exit the function immediately
    // The "else" block MUST exit — return, throw, or break
    guard let id = userID else {
        print("No user ID - cannot load profile.")
        return // Exit the function
    }
    
    // If we reach this line, id is a regular String — guaranteed
    // Notice that id is available for the REST of the function
    // (unlike if let, where it was only available inside the block)
    print("Loading profile for user: \(id)")
    print("Profile loaded successfully.")
}

//loadProfile(userID: "User_12345") // Loads profile
//loadProfile(userID: nil) // Prints error, returns early


// if let vs guard let: Choosing the right tool for the situation
// Use if let when you want to do something IF the value exists
// The unwrapped value is only available inside the block

struct User {
    var nickname: String?
}

//let user = User(nickname: "Himansu")
let user = User(nickname: nil)

if let nickname = user.nickname {
    print("Hi \(nickname)!") // nickname exists here
}
// nickname does NOT exist here

// Use guard let when the function cannot proceed without the value
// The unwrapped value is available for the rest of the function

func processOrder(orderID: String?) {
    guard let id = orderID else { return }
    // id is available for the entire rest of the function
    print("Processing order: \(id)")
}

//processOrder(orderID: "1")
processOrder(orderID: nil)


// multiple guard: Unwrap several optionals at the start of a function
func sendMessage(from sender: String?, to recipient: String?, body: String?) {
    
    // Unwrap all required inputs at once
    guard let from = sender,
            let to = recipient,
          let message = body else {
        print("Missing required field.")
        return
    }
    
    print("\(from) -> \(to): \(message)")
}

//sendMessage(from: nil, to: nil, body: nil)
sendMessage(from: "Himansu", to: "Bulu", body: "How are you ?")
