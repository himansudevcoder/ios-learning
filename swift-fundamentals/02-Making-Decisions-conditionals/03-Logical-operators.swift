//let age = 17
//let hasSubscription = true
//let isBirthday = false
//
//if age >= 18 && hasSubscription {
//    print("Enjoy the content!")
//}
//
//if hasSubscription || isBirthday {
//    print("You get a bonus reward!")
//}
//
//if !isBirthday {
//    print("No birthday bonus today!")
//}


// && AND — every condition must pass

//let hasID = true
//let isOnGuestList = true
//
//if hasID && isOnGuestList {
//    print("Welcome in!")
//} else {
//    print("Sorry, you need both")
//}


// || OR — any one condition being true is enough

//let isStudent = false
//let isSenior = false
//
//if isStudent || isSenior {
//    print("Discounted Ticket!")
//} else {
//    print("Full price.")
//}


// ! NOT — flip the Bool value

//var isGameOver = false
//var isGameOver = true
//
//if !isGameOver {
//    print("Keep playing!")
//} else {
//    print("Game is over")
//}


// combined Mix operators with parentheses for complex logic

let isWeekend = true
let hasChores = false
let friendsAvailable = true

//if isWeekend && (!hasChores || friendsAvailable) {
//    print("Let's go!")
//}

if isWeekend && (hasChores || friendsAvailable) {
    print("Picnic cancel.")
}
