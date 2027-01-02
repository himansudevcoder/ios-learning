// Basic Custom Error Enum
// A custom error type is an enum that conforms to Error
//enum NetworkError: Error {
//    case noConnection          // device is offline
//    case timeout               // server took too long
//    case serverError           // server returned a 5xx status
//    case invalidResponse       // couldn't parse what the server sent back
//}

//func fetchData(from url: String) throws -> String {
//    // In a real app this would make a network request
//    let isOnline = false
//    guard isOnline else {
//        throw NetworkError.noConnection  // throw the named case
//    }
//    return "{ \"data\": true }"
//}
//
//do {
//    let result = try fetchData(from: "https://api.example.com/user")
//    print(result)
//} catch NetworkError.noConnection {
//    print("Please check your internet connection.")
//} catch NetworkError.timeout {
//    print("The request timed out. Try again.")
//} catch {
//    print("Unexpected error: \(error)")
//}


// Adding Associated Values
// associated values: Carry extra context along with the error
// Associated values let you attach info to an error case
//enum NetworkError: Error {
//    case noConnection
//    case serverError(statusCode: Int)   // carries the HTTP status code
//    case invalidResponse(reason: String) // carries a description
//}
//
//func makeRequest() throws {
//    throw NetworkError.serverError(statusCode: 503)  // attach the code when throwing
//}
//
//do {
//    try makeRequest()
//} catch NetworkError.serverError(let code) {
//    print("Server returned \(code)")  // unwrap it in the catch clause
//} catch {
//    print("Error: \(error)")
//}
//

// LocalizedError: Make errors show user-readable messages
// Conforming to LocalizedError gives your errors a .localizedDescription
//enum NetworkError: Error, LocalizedError {
//    case noConnection
//    case serverError(statusCode: Int)
//    
//    // errorDescription is the property LocalizedError requires you to implement
//    var errorDescription: String? {
//        switch self {
//        case .noConnection:
//            return "No internet connection. Please check your network."
//        case .serverError(let code):
//            return "Server error (code \(code)). Please try again later."
//        }
//    }
//
//}



// Now you can use .localizedDescription to get the user-friendly message
//let error = NetworkError.noConnection
//print(error.localizedDescription)
// "No internet connection. Please check your network."


// multiple error types: Separate enums for separate domains
// Keep error types scoped to their domain — don't put everything in one enum
enum ValidationError: Error {
    case emptyField(name: String)
    case invalidEmail
    case passwordTooShort(minimum: Int)
}

enum DatabaseError: Error {
    case notFound(id: Int)
    case duplicateEntry
    case corruptData
}

// In a real app, you'll typically have separate error enums for different concerns: one for networking, one for validation, one for data persistence. This keeps each error type focused and easy to read.


