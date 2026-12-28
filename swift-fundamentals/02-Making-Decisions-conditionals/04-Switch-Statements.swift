//let day = ""
//
//switch day {
//case "Monday":
//    print("Back to the grind.")
//case "Friday":
//    print("Almost the weekend!")
//case "Saturday":
//    print("Enjoy your weekend!")
//default:
//    print("Just another weekend!")
//}


// More Powerful Ways to Use switch
// range matching: Match a whole range of numbers with one case
//let score = 95
//
//switch score {
//case 90...100:
//    print("Grade: A")
//case 80...89:
//    print("Grade: B")
//case 70...79:
//    print("Grade: C")
//default:
//    print("Grade: F")
//}


// multiple values per case: Group values that produce the same result
//let month = 12
//
//switch month {
//case 1, 2, 3:
//    print("Winter / Early Spring")
//case 4, 5, 6:
//    print("Spring / Early Summer")
//case 7, 8, 9:
//    print("Summer / Early Autumn")
//case 10, 11, 12:
//    print("Autumn / Winter")
//default:
//    print("Invalid month number")
//}


// where clause: Add an extra condition to a case
let temperature = 34

switch temperature {
case let t where t < 0:
    print("Freezing: \(t) degrees.")
case let t where t > 30:
    print("Very hot: \(t) degrees.")
default:
    print("Temperatur: \(temperature)")
}

