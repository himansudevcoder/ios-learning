//let score = 75
//
//if score >= 90 {
//    print("Grade: A")
//} else if score >= 80 {
//    print("Grade: B")
//} else if score >= 70 {
//    print("Grade: C")
//} else {
//    print("Grade: F")
//}

// if only: Do something when true, otherwise do nothing at all
//let isRaining = true
//
//if isRaining {
//    print("Don't forget your umbrella!")
//}


// if / else: Do one thing when true, a different thing when false

//let isLoggedIn = false
//
//if isLoggedIn {
//    print("Welcome back!")
//} else {
//    print("Please sign in.")
//}


// if / else if / else: Handle three or more possible outcomes

//let hour = 19
//if hour < 12 {
//    print("Good Morning!")
//} else if hour < 18 {
//    print("Good afternoon!")
//} else {
//    print("Good Evening!")
//}

// nested if: An if statement inside another if statement

let hasTicket = true
let age = 18

if hasTicket {
    if age >= 18 {
        print("Enjoy the show")
    } else {
        print("Sorry, adults only!")
    }
} else {
    print("No ticket, no entry.")
}
